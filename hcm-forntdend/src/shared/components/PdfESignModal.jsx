import React, { useState, useRef, useEffect } from 'react';
import { PDFDocument, StandardFonts, rgb } from 'pdf-lib';
import { X, PenTool, Type, Eraser, CheckCircle2, Loader2, ShieldCheck } from 'lucide-react';
import { uploadAPI } from '../../utils/apiService';

const PLACEMENT_COORDS = {
  'i9-section1': { sigX: 0.17, sigY: 0.538, dateX: 0.62, dateY: 0.546, label: 'Employee E-Signature (Section 1)' },
  'i9-section2': { sigX: 0.38, sigY: 0.088, dateX: 0.78, dateY: 0.095, label: 'Employer E-Signature (Section 2)' },
  'w4-step5': { sigX: 0.14, sigY: 0.105, dateX: 0.72, dateY: 0.112, label: 'Employee E-Signature (Step 5)' },
};

const findAcroFormBoxes = (pdfDoc, placement, pageWidth, pageHeight) => {
  try {
    const form = pdfDoc.getForm();
    const fields = form.getFields();
    const firstPageRef = pdfDoc.getPages()[0].ref;
    const widgets = [];
    for (const f of fields) {
      const name = (f.getName() || '').toLowerCase();
      for (const w of f.acroField.getWidgets()) {
        const pRef = w.P();
        if (pRef && pRef !== firstPageRef) continue;
        const rect = w.getRectangle();
        if (rect && rect.width > 0 && rect.height > 0) widgets.push({ name, rect });
      }
    }
    if (placement === 'i9-section1') {
      const sig = widgets.find((w) => w.name.includes('signature of employee') || (w.name.includes('signature') && w.rect.y > pageHeight * 0.45));
      const dt = widgets.find((w) => (w.name.includes('today') || w.name.includes('date')) && w.rect.y > pageHeight * 0.45 && w.rect.x > pageWidth * 0.45);
      if (sig) return { sigRect: sig.rect, dateRect: dt?.rect };
    } else if (placement === 'i9-section2') {
      const sig = widgets.find((w) => w.name.includes('signature of employer') || (w.name.includes('signature') && w.rect.y < pageHeight * 0.35));
      const dt = widgets.find((w) => (w.name.includes('today') || w.name.includes('date')) && w.rect.y < pageHeight * 0.35 && w.rect.x > pageWidth * 0.45);
      if (sig) return { sigRect: sig.rect, dateRect: dt?.rect };
    } else if (placement === 'w4-step5') {
      const sig = widgets.find((w) => w.name.includes('signature') && w.rect.y < pageHeight * 0.3);
      const dt = widgets.find((w) => w.name.includes('date') && w.rect.y < pageHeight * 0.3 && w.rect.x > pageWidth * 0.5);
      if (sig) return { sigRect: sig.rect, dateRect: dt?.rect };
    }
  } catch {
    // Fallback to calibrated coordinates when PDF has no AcroForm fields
  }
  return null;
};

export default function PdfESignModal({
  isOpen,
  onClose,
  title = 'E-Sign Document',
  subtitle = 'Draw or type your legal signature to sign this PDF.',
  pdfUrl,
  fileName = 'Signed_Document.pdf',
  placement = 'i9-section1',
  attestationText = 'I attest, under penalty of perjury, that the information provided in this form is true and correct and that this electronic signature is my legally binding signature.',
  defaultSignerName = '',
  onSigned,
}) {
  const [mode, setMode] = useState('draw'); // 'draw' | 'type'
  const [typedName, setTypedName] = useState(defaultSignerName || '');
  const [hasDrawn, setHasDrawn] = useState(false);
  const [agreed, setAgreed] = useState(false);
  const [signing, setSigning] = useState(false);
  const [error, setError] = useState('');

  const canvasRef = useRef(null);
  const drawingRef = useRef(false);

  useEffect(() => {
    if (isOpen) {
      setTypedName(defaultSignerName || '');
      setHasDrawn(false);
      setAgreed(false);
      setError('');
      setTimeout(() => {
        const canvas = canvasRef.current;
        if (canvas) {
          const ctx = canvas.getContext('2d');
          ctx.clearRect(0, 0, canvas.width, canvas.height);
        }
      }, 50);
    }
  }, [isOpen, defaultSignerName]);

  if (!isOpen) return null;

  const getCoords = (e) => {
    const canvas = canvasRef.current;
    const rect = canvas.getBoundingClientRect();
    const clientX = e.touches ? e.touches[0].clientX : e.clientX;
    const clientY = e.touches ? e.touches[0].clientY : e.clientY;
    return {
      x: ((clientX - rect.left) / rect.width) * canvas.width,
      y: ((clientY - rect.top) / rect.height) * canvas.height,
    };
  };

  const startDraw = (e) => {
    e.preventDefault();
    const canvas = canvasRef.current;
    const ctx = canvas.getContext('2d');
    const { x, y } = getCoords(e);
    ctx.beginPath();
    ctx.moveTo(x, y);
    ctx.lineWidth = 2.4;
    ctx.lineCap = 'round';
    ctx.lineJoin = 'round';
    ctx.strokeStyle = '#0f172a';
    drawingRef.current = true;
  };

  const draw = (e) => {
    if (!drawingRef.current) return;
    e.preventDefault();
    const canvas = canvasRef.current;
    const ctx = canvas.getContext('2d');
    const { x, y } = getCoords(e);
    ctx.lineTo(x, y);
    ctx.stroke();
    setHasDrawn(true);
  };

  const stopDraw = () => {
    drawingRef.current = false;
  };

  const clearCanvas = () => {
    const canvas = canvasRef.current;
    if (canvas) {
      canvas.getContext('2d').clearRect(0, 0, canvas.width, canvas.height);
    }
    setHasDrawn(false);
  };

  const buildTypedSignaturePng = () => {
    const offscreen = document.createElement('canvas');
    offscreen.width = 480;
    offscreen.height = 130;
    const ctx = offscreen.getContext('2d');
    ctx.clearRect(0, 0, offscreen.width, offscreen.height);
    ctx.font = 'italic 600 40px Georgia, "Times New Roman", serif';
    ctx.fillStyle = '#0f172a';
    ctx.textBaseline = 'middle';
    ctx.fillText(typedName.trim(), 16, 65);
    return offscreen.toDataURL('image/png');
  };

  const handleApplySignature = async () => {
    setError('');
    if (!pdfUrl) {
      setError('No uploaded PDF found to sign.');
      return;
    }
    if (mode === 'draw' && !hasDrawn) {
      setError('Please draw your signature above.');
      return;
    }
    if (mode === 'type' && !typedName.trim()) {
      setError('Please type your full legal name.');
      return;
    }
    if (!agreed) {
      setError('Please confirm the legal attestation checkbox.');
      return;
    }

    setSigning(true);
    try {
      const sigPngDataUrl = mode === 'draw' ? canvasRef.current.toDataURL('image/png') : buildTypedSignaturePng();
      const sigBytes = await fetch(sigPngDataUrl).then((r) => r.arrayBuffer());

      const resp = await fetch(pdfUrl);
      if (!resp.ok) throw new Error('Unable to load uploaded file for signing.');
      const srcBytes = new Uint8Array(await resp.arrayBuffer());

      const isPdf = srcBytes.length >= 4 &&
        srcBytes[0] === 0x25 && srcBytes[1] === 0x50 && srcBytes[2] === 0x44 && srcBytes[3] === 0x46; // %PDF

      let pdfDoc;
      if (isPdf) {
        pdfDoc = await PDFDocument.load(srcBytes, { ignoreEncryption: true });
      } else {
        pdfDoc = await PDFDocument.create();
        const page = pdfDoc.addPage([595, 842]);
        let embeddedImg;
        try {
          embeddedImg = await pdfDoc.embedPng(srcBytes);
        } catch {
          embeddedImg = await pdfDoc.embedJpg(srcBytes);
        }
        const dims = embeddedImg.scaleToFit(535, 700);
        page.drawImage(embeddedImg, { x: 30, y: 812 - dims.height, width: dims.width, height: dims.height });
      }

      const pages = pdfDoc.getPages();
      const firstPage = pages[0];
      const { width, height } = firstPage.getSize();
      const sigImage = await pdfDoc.embedPng(sigBytes);
      const font = await pdfDoc.embedFont(StandardFonts.HelveticaBold);

      const coords = PLACEMENT_COORDS[placement] || PLACEMENT_COORDS['i9-section1'];
      const detected = findAcroFormBoxes(pdfDoc, placement, width, height);
      const todayFormatted = new Date().toLocaleDateString('en-US', { month: '2-digit', day: '2-digit', year: 'numeric' });

      const sigWidth = detected?.sigRect ? Math.min(140, Math.max(80, detected.sigRect.width - 8)) : 140;
      const sigHeight = detected?.sigRect ? Math.min(34, Math.max(18, detected.sigRect.height - 2)) : 32;
      const drawX = detected?.sigRect ? detected.sigRect.x + 4 : width * coords.sigX;
      const drawY = detected?.sigRect ? detected.sigRect.y + 1 : height * coords.sigY;

      const dateX = detected?.dateRect ? detected.dateRect.x + 6 : width * coords.dateX;
      const dateY = detected?.dateRect ? detected.dateRect.y + Math.max(3, (detected.dateRect.height - 10) / 2) : height * coords.dateY;

      firstPage.drawImage(sigImage, { x: drawX, y: drawY, width: sigWidth, height: sigHeight });
      firstPage.drawText(todayFormatted, {
        x: dateX,
        y: dateY,
        size: 10,
        font,
        color: rgb(0.06, 0.09, 0.16),
      });

      const signedBytes = await pdfDoc.save();
      const signedFile = new File([signedBytes], fileName, { type: 'application/pdf' });
      const uploadRes = await uploadAPI.uploadDocument(signedFile, 'pre-onboarding');
      const newUrl = uploadRes.data?.data?.url;
      if (!newUrl) throw new Error('Failed to upload signed PDF.');

      await onSigned?.({
        url: newUrl,
        signerName: mode === 'type' ? typedName.trim() : (defaultSignerName || 'Electronically Signed'),
        signedAt: new Date().toISOString(),
        method: mode,
      });
      onClose();
    } catch (err) {
      setError(err?.response?.data?.message || err?.message || 'Failed to apply E-Signature.');
    } finally {
      setSigning(false);
    }
  };

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center bg-slate-950/60 backdrop-blur-sm p-4">
      <div className="w-full max-w-lg rounded-2xl bg-white dark:bg-slate-900 border border-slate-200 dark:border-slate-800 shadow-2xl overflow-hidden">
        <div className="px-5 py-4 border-b border-slate-200 dark:border-slate-800 flex items-center justify-between">
          <div className="flex items-center gap-2.5">
            <div className="w-9 h-9 rounded-xl bg-primary-50 dark:bg-primary-950/50 text-primary-600 flex items-center justify-center">
              <ShieldCheck size={18} />
            </div>
            <div>
              <h3 className="text-sm font-black text-slate-900 dark:text-white">{title}</h3>
              <p className="text-[11px] text-slate-500">{subtitle}</p>
            </div>
          </div>
          <button type="button" onClick={onClose} className="p-1.5 rounded-lg text-slate-400 hover:text-slate-600 cursor-pointer">
            <X size={18} />
          </button>
        </div>

        <div className="p-5 space-y-4">
          <div className="flex gap-2">
            <button
              type="button"
              onClick={() => setMode('draw')}
              className={`flex-1 h-9 rounded-xl text-xs font-bold inline-flex items-center justify-center gap-1.5 border cursor-pointer transition-colors ${
                mode === 'draw'
                  ? 'bg-primary-600 text-white border-primary-600'
                  : 'bg-slate-50 dark:bg-slate-800 text-slate-700 dark:text-slate-300 border-slate-200 dark:border-slate-700'
              }`}
            >
              <PenTool size={14} />
              <span>Draw Signature</span>
            </button>
            <button
              type="button"
              onClick={() => setMode('type')}
              className={`flex-1 h-9 rounded-xl text-xs font-bold inline-flex items-center justify-center gap-1.5 border cursor-pointer transition-colors ${
                mode === 'type'
                  ? 'bg-primary-600 text-white border-primary-600'
                  : 'bg-slate-50 dark:bg-slate-800 text-slate-700 dark:text-slate-300 border-slate-200 dark:border-slate-700'
              }`}
            >
              <Type size={14} />
              <span>Type Signature</span>
            </button>
          </div>

          {mode === 'draw' ? (
            <div className="space-y-2">
              <div className="flex items-center justify-between">
                <span className="text-[11px] font-bold text-slate-500">Sign inside the box below</span>
                <button type="button" onClick={clearCanvas} className="inline-flex items-center gap-1 text-[11px] font-bold text-slate-500 hover:text-rose-600 cursor-pointer">
                  <Eraser size={12} />
                  <span>Clear</span>
                </button>
              </div>
              <canvas
                ref={canvasRef}
                width={460}
                height={140}
                onMouseDown={startDraw}
                onMouseMove={draw}
                onMouseUp={stopDraw}
                onMouseLeave={stopDraw}
                onTouchStart={startDraw}
                onTouchMove={draw}
                onTouchEnd={stopDraw}
                className="w-full h-36 rounded-xl border-2 border-dashed border-slate-300 dark:border-slate-700 bg-slate-50 cursor-crosshair touch-none"
              />
            </div>
          ) : (
            <div className="space-y-2">
              <label className="block text-xs font-bold text-slate-600 dark:text-slate-300">Full Legal Name</label>
              <input
                type="text"
                value={typedName}
                onChange={(e) => setTypedName(e.target.value)}
                placeholder="Type your full legal name"
                className="w-full h-10 px-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50 dark:bg-slate-800 text-sm"
              />
              <div className="h-20 rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50 flex items-center justify-center px-4">
                <span className="text-2xl italic font-serif text-slate-900">
                  {typedName.trim() || 'Signature Preview'}
                </span>
              </div>
            </div>
          )}

          <label className="flex items-start gap-2.5 p-3 rounded-xl bg-slate-50 dark:bg-slate-800/50 border border-slate-200 dark:border-slate-800 cursor-pointer">
            <input
              type="checkbox"
              checked={agreed}
              onChange={(e) => setAgreed(e.target.checked)}
              className="mt-0.5 h-4 w-4 rounded border-slate-300 text-primary-600"
            />
            <span className="text-[11px] leading-relaxed text-slate-600 dark:text-slate-300">{attestationText}</span>
          </label>

          {error && (
            <p className="text-xs font-semibold text-rose-600 dark:text-rose-400">{error}</p>
          )}
        </div>

        <div className="px-5 py-3.5 border-t border-slate-200 dark:border-slate-800 flex items-center justify-end gap-2.5 bg-slate-50/70 dark:bg-slate-900">
          <button
            type="button"
            onClick={onClose}
            disabled={signing}
            className="h-9 px-4 rounded-xl border border-slate-200 dark:border-slate-700 text-xs font-bold text-slate-700 dark:text-slate-300 cursor-pointer"
          >
            Cancel
          </button>
          <button
            type="button"
            onClick={handleApplySignature}
            disabled={signing}
            className="h-9 px-5 rounded-xl bg-primary-600 hover:bg-primary-700 text-white text-xs font-bold inline-flex items-center gap-1.5 cursor-pointer disabled:opacity-50"
          >
            {signing ? <Loader2 size={14} className="animate-spin" /> : <CheckCircle2 size={14} />}
            <span>{signing ? 'Signing PDF...' : 'Apply E-Signature'}</span>
          </button>
        </div>
      </div>
    </div>
  );
}
