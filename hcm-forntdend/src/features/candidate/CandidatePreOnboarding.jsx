import React, { useState, useEffect } from 'react';
import {
  FileText,
  ShieldCheck,
  Landmark,
  UserCheck,
  Upload,
  CheckCircle2,
  Loader2,
  Save,
  ExternalLink,
  PenTool
} from 'lucide-react';
import { candidateAPI, uploadAPI } from '../../utils/apiService';
import PageHeader from '../../shared/components/ui/PageHeader';
import PdfESignModal from '../../shared/components/PdfESignModal';
import { cn } from '../../utils/cn';

const TABS = [
  { id: 'documents', label: 'Identification Document', icon: FileText },
  { id: 'tax', label: 'Form I-9 & W-4', icon: ShieldCheck },
  { id: 'deposit', label: 'Direct Deposit & Policies', icon: Landmark },
  { id: 'bgv', label: 'Background Check', icon: UserCheck },
];

export default function CandidatePreOnboarding() {
  const [activeTab, setActiveTab] = useState('documents');
  const [loading, setLoading] = useState(true);
  const [saving, setSaving] = useState(false);
  const [uploadingField, setUploadingField] = useState(null);
  const [toast, setToast] = useState(null);
  const [onboarding, setOnboarding] = useState(null);
  const [eSignTarget, setESignTarget] = useState(null);

  const [form, setForm] = useState({
    documents: { govIdUrl: '', educationUrl: '', voidedCheckUrl: '', signedI9Url: '', signedW4Url: '' },
    i9Form: {
      legalName: '',
      otherLastNames: '',
      address: '',
      aptNumber: '',
      cityStateZip: '',
      dob: '',
      ssn: '',
      email: '',
      phone: '',
      workAuthStatus: 'US Citizen',
      documentNumber: '',
      expirationDate: '',
      signature: '',
      signedAt: ''
    },
    w4Form: {
      legalName: '',
      ssn: '',
      address: '',
      filingStatus: 'Single or Married filing separately',
      multipleJobs: false,
      qualifyingChildren: '0',
      otherDependents: '0',
      dependentsAmount: '0',
      otherIncome: '0',
      deductions: '0',
      extraWithholding: '0',
      signature: '',
      signedAt: ''
    },
    directDeposit: { bankName: '', accountHolderName: '', routingNumber: '', accountNumber: '', accountType: 'Checking' },
    policyAcknowledgments: { codeOfConduct: false, privacyPolicy: false, handbook: false },
    backgroundCheck: {
      consentSigned: false,
      dob: '',
      ssnLast4: '',
      criminalCheck: true,
      employmentCheck: true,
      educationCheck: true,
      drugScreening: false,
      referenceName: '',
      referenceContact: '',
      referenceRelation: ''
    }
  });

  const notify = (message, type = 'success') => {
    setToast({ message, type });
    setTimeout(() => setToast(null), 3500);
  };

  useEffect(() => {
    (async () => {
      try {
        const res = await candidateAPI.getPreOnboarding();
        const data = res.data?.data;
        if (data?.onboarding) setOnboarding(data.onboarding);
        if (data?.compliance) setForm(data.compliance);
      } catch (err) {
        notify(err.response?.data?.message || 'Failed to load pre-onboarding details', 'error');
      } finally {
        setLoading(false);
      }
    })();
  }, []);

  const handleFileUpload = async (field, file) => {
    if (!file) return;
    setUploadingField(field);
    try {
      const res = await uploadAPI.uploadDocument(file, 'hcm/pre-onboarding');
      const url = res.data?.data?.url;
      if (url) {
        setForm((prev) => ({
          ...prev,
          documents: { ...prev.documents, [field]: url }
        }));
        notify('Document uploaded successfully');
      }
    } catch (err) {
      notify(err.response?.data?.message || 'Document upload failed', 'error');
    } finally {
      setUploadingField(null);
    }
  };

  const handleSave = async (e) => {
    if (e) e.preventDefault();
    setSaving(true);
    try {
      const res = await candidateAPI.savePreOnboarding(form);
      if (res.data?.data?.onboarding) setOnboarding(res.data.data.onboarding);
      notify('Pre-onboarding & compliance details saved!');
    } catch (err) {
      notify(err.response?.data?.message || 'Failed to save details', 'error');
    } finally {
      setSaving(false);
    }
  };

  if (loading) {
    return (
      <div className="flex items-center justify-center min-h-[360px]">
        <Loader2 className="animate-spin text-primary-600" size={28} />
      </div>
    );
  }

  return (
    <div className="space-y-6 pb-12">
      <PageHeader
        title="Pre-Onboarding & Compliance"
        description="Upload your Identification Documents, complete Form I-9 / W-4, set up Direct Deposit, and authorize Background Screening."
      />

      {toast && (
        <div
          className={cn(
            'px-4 py-3 rounded-xl text-sm font-semibold border',
            toast.type === 'error'
              ? 'bg-rose-50 text-rose-700 border-rose-200 dark:bg-rose-950/40 dark:text-rose-300 dark:border-rose-800'
              : 'bg-emerald-50 text-emerald-700 border-emerald-200 dark:bg-emerald-950/40 dark:text-emerald-300 dark:border-emerald-800'
          )}
        >
          {toast.message}
        </div>
      )}

      {/* Progress & BGV Status Banner */}
      <div className="bg-white dark:bg-slate-900 border border-slate-200 dark:border-slate-800 rounded-2xl p-5 flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <p className="text-xs font-bold uppercase tracking-wider text-slate-400">Pre-Onboarding Progress</p>
          <p className="text-lg font-black text-slate-900 dark:text-white mt-0.5">
            {onboarding ? `${onboarding.progress || 0}% Complete` : 'Ready to Start'}
            {onboarding?.role ? ` • ${onboarding.role}` : ''}
          </p>
        </div>
        <div className="flex items-center gap-3">
          <span className="text-xs font-bold text-slate-500">Background Check:</span>
          <span className="px-3 py-1 rounded-full text-xs font-bold bg-primary-50 text-primary-700 dark:bg-primary-950/40 dark:text-primary-300 border border-primary-200 dark:border-primary-800">
            {onboarding?.backgroundCheckStatus || 'Not Started'}
          </span>
        </div>
      </div>

      {/* Tabs */}
      <div className="flex flex-wrap gap-2">
        {TABS.map((tab) => {
          const Icon = tab.icon;
          const active = activeTab === tab.id;
          return (
            <button
              key={tab.id}
              type="button"
              onClick={() => setActiveTab(tab.id)}
              className={cn(
                'px-4 py-2.5 rounded-xl text-xs font-bold flex items-center gap-2 border transition-all cursor-pointer',
                active
                  ? 'bg-primary-600 text-white border-primary-600 shadow-sm'
                  : 'bg-white dark:bg-slate-900 text-slate-600 dark:text-slate-300 border-slate-200 dark:border-slate-800 hover:border-primary-300'
              )}
            >
              <Icon size={15} />
              <span>{tab.label}</span>
            </button>
          );
        })}
      </div>

      <form onSubmit={handleSave} className="bg-white dark:bg-slate-900 border border-slate-200 dark:border-slate-800 rounded-2xl p-6 space-y-6">
        {/* TAB 1: IDENTIFICATION DOCUMENT */}
        {activeTab === 'documents' && (
          <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
            {[
              { key: 'govIdUrl', label: 'Government ID Proof', desc: 'Passport, National ID, or Driving License' },
              { key: 'educationUrl', label: 'Educational Certificates', desc: 'Degree or highest qualification proof' }
            ].map((doc) => {
              const url = form.documents[doc.key];
              const isUploading = uploadingField === doc.key;
              return (
                <div key={doc.key} className="p-4 rounded-xl border border-slate-200 dark:border-slate-800 bg-slate-50/50 dark:bg-slate-800/30 space-y-3">
                  <div>
                    <h3 className="text-sm font-bold text-slate-900 dark:text-white">{doc.label}</h3>
                    <p className="text-xs text-slate-500 mt-0.5">{doc.desc}</p>
                  </div>
                  <label className="w-full h-10 px-3 rounded-xl border border-dashed border-slate-300 dark:border-slate-700 bg-white dark:bg-slate-900 flex items-center justify-center gap-2 text-xs font-bold text-slate-700 dark:text-slate-200 cursor-pointer hover:border-primary-500">
                    {isUploading ? <Loader2 size={14} className="animate-spin" /> : <Upload size={14} />}
                    <span>{isUploading ? 'Uploading...' : url ? 'Replace File' : 'Upload PDF / Image'}</span>
                    <input
                      type="file"
                      accept=".pdf,.png,.jpg,.jpeg,.doc,.docx"
                      className="hidden"
                      onChange={(e) => handleFileUpload(doc.key, e.target.files?.[0])}
                    />
                  </label>
                  {url && (
                    <a
                      href={url}
                      target="_blank"
                      rel="noreferrer"
                      className="inline-flex items-center gap-1.5 text-xs font-bold text-emerald-600 dark:text-emerald-400 hover:underline"
                    >
                      <CheckCircle2 size={14} />
                      <span>Uploaded — View File</span>
                      <ExternalLink size={12} />
                    </a>
                  )}
                </div>
              );
            })}
          </div>
        )}

        {/* TAB 2: FORM I-9 & W-4 */}
        {activeTab === 'tax' && (
          <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
            {[
              {
                key: 'signedI9Url',
                formKey: 'i9Form',
                placement: 'i9-section1',
                fileName: 'Form_I9_Section1_Signed.pdf',
                title: 'Form I-9 (USCIS Section 1)',
                desc: 'Open the official fillable USCIS Form I-9 PDF, complete your details, upload it, and apply your E-Signature.',
                officialUrl: 'https://www.uscis.gov/sites/default/files/document/forms/i-9.pdf',
                officialLabel: 'Official USCIS Form I-9 PDF',
                uploadLabel: 'Upload Filled Form I-9 (PDF)',
                replaceLabel: 'Replace Form I-9 (PDF)',
                signLabel: 'E-Sign Form I-9',
              },
              {
                key: 'signedW4Url',
                formKey: 'w4Form',
                placement: 'w4-step5',
                fileName: 'Form_W4_Signed.pdf',
                title: 'Form W-4 (IRS Withholding Certificate)',
                desc: 'Open the official fillable IRS Form W-4 PDF, complete your details, upload it, and apply your E-Signature.',
                officialUrl: 'https://www.irs.gov/pub/irs-pdf/fw4.pdf',
                officialLabel: 'Official IRS Form W-4 PDF',
                uploadLabel: 'Upload Filled Form W-4 (PDF)',
                replaceLabel: 'Replace Form W-4 (PDF)',
                signLabel: 'E-Sign Form W-4',
              }
            ].map((item) => {
              const url = form.documents[item.key];
              const isUploading = uploadingField === item.key;
              const sigMeta = form[item.formKey];
              const isSigned = Boolean(sigMeta?.signedAt);
              return (
                <div key={item.key} className="p-5 rounded-xl border border-slate-200 dark:border-slate-800 bg-slate-50/50 dark:bg-slate-800/30 space-y-4">
                  <div>
                    <h3 className="text-sm font-black text-slate-900 dark:text-white uppercase tracking-wider">{item.title}</h3>
                    <p className="text-xs text-slate-500 mt-1">{item.desc}</p>
                  </div>

                  <a
                    href={item.officialUrl}
                    target="_blank"
                    rel="noreferrer"
                    className="w-full h-10 px-4 rounded-xl bg-slate-900 dark:bg-slate-800 text-white text-xs font-bold inline-flex items-center justify-center gap-2 hover:bg-slate-800 transition-colors"
                  >
                    <span>{item.officialLabel}</span>
                    <ExternalLink size={13} />
                  </a>

                  <div className="space-y-2.5 pt-2 border-t border-slate-200/70 dark:border-slate-700/70">
                    <label className="w-full h-10 px-3 rounded-xl border border-dashed border-slate-300 dark:border-slate-700 bg-white dark:bg-slate-900 flex items-center justify-center gap-2 text-xs font-bold text-slate-700 dark:text-slate-200 cursor-pointer hover:border-primary-500">
                      {isUploading ? <Loader2 size={14} className="animate-spin" /> : <Upload size={14} />}
                      <span>{isUploading ? 'Uploading...' : url ? item.replaceLabel : item.uploadLabel}</span>
                      <input
                        type="file"
                        accept=".pdf,.png,.jpg,.jpeg"
                        className="hidden"
                        onChange={(e) => handleFileUpload(item.key, e.target.files?.[0])}
                      />
                    </label>

                    {url && (
                      <div className="flex flex-wrap items-center justify-between gap-2 pt-1">
                        <a
                          href={url}
                          target="_blank"
                          rel="noreferrer"
                          className="inline-flex items-center gap-1.5 text-xs font-bold text-emerald-600 dark:text-emerald-400 hover:underline"
                        >
                          <CheckCircle2 size={14} />
                          <span>{isSigned || sigMeta?.employerSignedAt ? 'Signed PDF — View' : 'Uploaded — View File'}</span>
                          <ExternalLink size={12} />
                        </a>

                        <button
                          type="button"
                          onClick={() => setESignTarget(item)}
                          className={`h-8 px-3 rounded-lg text-xs font-bold inline-flex items-center gap-1.5 cursor-pointer transition-colors ${
                            isSigned
                              ? 'bg-emerald-50 text-emerald-700 border border-emerald-200 hover:bg-emerald-100 dark:bg-emerald-950/40 dark:text-emerald-300 dark:border-emerald-800'
                              : 'bg-primary-600 text-white hover:bg-primary-700'
                          }`}
                        >
                          <PenTool size={12} />
                          <span>{isSigned ? 'Re-Sign' : item.signLabel}</span>
                        </button>
                      </div>
                    )}

                    {isSigned && (
                      <p className="text-[11px] font-medium text-emerald-700 dark:text-emerald-400">
                        E-Signed on {new Date(sigMeta.signedAt).toLocaleDateString()} {sigMeta.signature ? `(${sigMeta.signature})` : ''}
                      </p>
                    )}

                    {item.formKey === 'i9Form' && sigMeta?.employerSignedAt && (
                      <div className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-lg bg-emerald-50 dark:bg-emerald-950/40 border border-emerald-200 dark:border-emerald-800 text-[11px] font-bold text-emerald-700 dark:text-emerald-300">
                        <CheckCircle2 size={12} />
                        <span>
                          Employer Section 2 Signed on {new Date(sigMeta.employerSignedAt).toLocaleDateString()}
                          {sigMeta.employerSignature ? ` (${sigMeta.employerSignature})` : ''}
                        </span>
                      </div>
                    )}
                  </div>
                </div>
              );
            })}
          </div>
        )}

        {/* TAB 3: DIRECT DEPOSIT & POLICIES */}
        {activeTab === 'deposit' && (
          <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
            <div className="p-5 rounded-xl border border-slate-200 dark:border-slate-800 space-y-3">
              <h3 className="text-sm font-black text-slate-900 dark:text-white uppercase tracking-wider">Direct Deposit Authorization</h3>
              <div>
                <label className="block text-xs font-bold text-slate-600 dark:text-slate-300 mb-1">Bank Name</label>
                <input
                  type="text"
                  value={form.directDeposit.bankName}
                  onChange={(e) => setForm({ ...form, directDeposit: { ...form.directDeposit, bankName: e.target.value } })}
                  placeholder="e.g. Chase Bank"
                  className="w-full h-10 px-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50 dark:bg-slate-800 text-sm"
                />
              </div>
              <div>
                <label className="block text-xs font-bold text-slate-600 dark:text-slate-300 mb-1">Account Holder Name</label>
                <input
                  type="text"
                  value={form.directDeposit.accountHolderName}
                  onChange={(e) => setForm({ ...form, directDeposit: { ...form.directDeposit, accountHolderName: e.target.value } })}
                  className="w-full h-10 px-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50 dark:bg-slate-800 text-sm"
                />
              </div>
              <div className="grid grid-cols-2 gap-3">
                <div>
                  <label className="block text-xs font-bold text-slate-600 dark:text-slate-300 mb-1">Routing Number</label>
                  <input
                    type="text"
                    value={form.directDeposit.routingNumber}
                    onChange={(e) => setForm({ ...form, directDeposit: { ...form.directDeposit, routingNumber: e.target.value.replace(/\D/g, '').slice(0, 9) } })}
                    placeholder="9-digit routing"
                    className="w-full h-10 px-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50 dark:bg-slate-800 text-sm"
                  />
                </div>
                <div>
                  <label className="block text-xs font-bold text-slate-600 dark:text-slate-300 mb-1">Account Number</label>
                  <input
                    type="text"
                    value={form.directDeposit.accountNumber}
                    onChange={(e) => setForm({ ...form, directDeposit: { ...form.directDeposit, accountNumber: e.target.value.replace(/\D/g, '').slice(0, 17) } })}
                    placeholder="Account number"
                    className="w-full h-10 px-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50 dark:bg-slate-800 text-sm"
                  />
                </div>
              </div>
              <div>
                <label className="block text-xs font-bold text-slate-600 dark:text-slate-300 mb-1">Account Type</label>
                <select
                  value={form.directDeposit.accountType}
                  onChange={(e) => setForm({ ...form, directDeposit: { ...form.directDeposit, accountType: e.target.value } })}
                  className="w-full h-10 px-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50 dark:bg-slate-800 text-sm"
                >
                  <option value="Checking">Checking</option>
                  <option value="Savings">Savings</option>
                </select>
              </div>
              <div className="pt-2 border-t border-slate-100 dark:border-slate-800 space-y-2">
                <div>
                  <label className="block text-xs font-bold text-slate-700 dark:text-slate-200">Voided Check / Bank Proof</label>
                  <p className="text-[11px] text-slate-500">For Direct Deposit verification</p>
                </div>
                <label className="w-full h-10 px-3 rounded-xl border border-dashed border-slate-300 dark:border-slate-700 bg-slate-50 dark:bg-slate-800/50 flex items-center justify-center gap-2 text-xs font-bold text-slate-700 dark:text-slate-200 cursor-pointer hover:border-primary-500">
                  {uploadingField === 'voidedCheckUrl' ? <Loader2 size={14} className="animate-spin" /> : <Upload size={14} />}
                  <span>{uploadingField === 'voidedCheckUrl' ? 'Uploading...' : form.documents.voidedCheckUrl ? 'Replace File' : 'Upload PDF / Image'}</span>
                  <input
                    type="file"
                    accept=".pdf,.png,.jpg,.jpeg,.doc,.docx"
                    className="hidden"
                    onChange={(e) => handleFileUpload('voidedCheckUrl', e.target.files?.[0])}
                  />
                </label>
                {form.documents.voidedCheckUrl && (
                  <a
                    href={form.documents.voidedCheckUrl}
                    target="_blank"
                    rel="noreferrer"
                    className="inline-flex items-center gap-1.5 text-xs font-bold text-emerald-600 dark:text-emerald-400 hover:underline"
                  >
                    <CheckCircle2 size={14} />
                    <span>Uploaded — View File</span>
                    <ExternalLink size={12} />
                  </a>
                )}
              </div>
            </div>

            <div className="p-5 rounded-xl border border-slate-200 dark:border-slate-800 space-y-3">
              <h3 className="text-sm font-black text-slate-900 dark:text-white uppercase tracking-wider">Policy Acknowledgments</h3>
              {[
                { key: 'codeOfConduct', label: 'I acknowledge and agree to the Company Code of Conduct & Ethics Policy.' },
                { key: 'privacyPolicy', label: 'I acknowledge the Data Privacy, Confidentiality & IT Security Policy.' },
                { key: 'handbook', label: 'I have received and reviewed the Employee Handbook.' }
              ].map((pol) => (
                <label key={pol.key} className="flex items-start gap-3 p-3 rounded-xl border border-slate-200 dark:border-slate-800 cursor-pointer hover:bg-slate-50 dark:hover:bg-slate-800/40">
                  <input
                    type="checkbox"
                    checked={Boolean(form.policyAcknowledgments[pol.key])}
                    onChange={(e) => setForm({
                      ...form,
                      policyAcknowledgments: { ...form.policyAcknowledgments, [pol.key]: e.target.checked }
                    })}
                    className="mt-0.5 h-4 w-4 rounded border-slate-300 text-primary-600"
                  />
                  <span className="text-xs font-medium text-slate-700 dark:text-slate-300">{pol.label}</span>
                </label>
              ))}
            </div>
          </div>
        )}

        {/* TAB 4: BACKGROUND & REFERENCE CHECK */}
        {activeTab === 'bgv' && (
          <div className="space-y-5">
            <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div>
                <label className="block text-xs font-bold text-slate-600 dark:text-slate-300 mb-1">Date of Birth</label>
                <input
                  type="date"
                  value={form.backgroundCheck.dob}
                  onChange={(e) => setForm({ ...form, backgroundCheck: { ...form.backgroundCheck, dob: e.target.value } })}
                  className="w-full h-10 px-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50 dark:bg-slate-800 text-sm"
                />
              </div>
              <div>
                <label className="block text-xs font-bold text-slate-600 dark:text-slate-300 mb-1">SSN / National ID (Last 4 Digits)</label>
                <input
                  type="text"
                  maxLength={4}
                  value={form.backgroundCheck.ssnLast4}
                  onChange={(e) => setForm({ ...form, backgroundCheck: { ...form.backgroundCheck, ssnLast4: e.target.value.replace(/\D/g, '').slice(0, 4) } })}
                  placeholder="e.g. 1234"
                  className="w-full h-10 px-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50 dark:bg-slate-800 text-sm"
                />
              </div>
            </div>

            <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
              <div>
                <label className="block text-xs font-bold text-slate-600 dark:text-slate-300 mb-1">Reference Name</label>
                <input
                  type="text"
                  value={form.backgroundCheck.referenceName}
                  onChange={(e) => setForm({ ...form, backgroundCheck: { ...form.backgroundCheck, referenceName: e.target.value } })}
                  placeholder="Previous Manager / Professor"
                  className="w-full h-10 px-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50 dark:bg-slate-800 text-sm"
                />
              </div>
              <div>
                <label className="block text-xs font-bold text-slate-600 dark:text-slate-300 mb-1">Reference Email / Phone</label>
                <input
                  type="text"
                  value={form.backgroundCheck.referenceContact}
                  onChange={(e) => setForm({ ...form, backgroundCheck: { ...form.backgroundCheck, referenceContact: e.target.value } })}
                  placeholder="email@company.com"
                  className="w-full h-10 px-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50 dark:bg-slate-800 text-sm"
                />
              </div>
              <div>
                <label className="block text-xs font-bold text-slate-600 dark:text-slate-300 mb-1">Relationship</label>
                <input
                  type="text"
                  value={form.backgroundCheck.referenceRelation}
                  onChange={(e) => setForm({ ...form, backgroundCheck: { ...form.backgroundCheck, referenceRelation: e.target.value } })}
                  placeholder="e.g. Former Supervisor"
                  className="w-full h-10 px-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50 dark:bg-slate-800 text-sm"
                />
              </div>
            </div>

            <div className="p-4 rounded-xl border border-slate-200 dark:border-slate-800 bg-slate-50/50 dark:bg-slate-800/30 space-y-2.5">
              <p className="text-xs font-bold uppercase tracking-wider text-slate-500">Screening Authorization Scope</p>
              <div className="grid grid-cols-2 sm:grid-cols-4 gap-2 text-xs font-semibold text-slate-700 dark:text-slate-300">
                {[
                  { key: 'criminalCheck', label: 'Criminal Check' },
                  { key: 'employmentCheck', label: 'Employment History' },
                  { key: 'educationCheck', label: 'Education Verification' },
                  { key: 'drugScreening', label: 'Drug Screening' }
                ].map((s) => (
                  <label key={s.key} className="flex items-center gap-2 cursor-pointer">
                    <input
                      type="checkbox"
                      checked={Boolean(form.backgroundCheck[s.key])}
                      onChange={(e) => setForm({
                        ...form,
                        backgroundCheck: { ...form.backgroundCheck, [s.key]: e.target.checked }
                      })}
                      className="h-4 w-4 rounded border-slate-300 text-primary-600"
                    />
                    <span>{s.label}</span>
                  </label>
                ))}
              </div>
            </div>

            <label className="flex items-start gap-3 p-4 rounded-xl border border-primary-200 dark:border-primary-800 bg-primary-50/40 dark:bg-primary-950/20 cursor-pointer">
              <input
                type="checkbox"
                checked={Boolean(form.backgroundCheck.consentSigned)}
                onChange={(e) => setForm({
                  ...form,
                  backgroundCheck: { ...form.backgroundCheck, consentSigned: e.target.checked }
                })}
                className="mt-0.5 h-4 w-4 rounded border-slate-300 text-primary-600"
              />
              <span className="text-xs font-semibold text-slate-800 dark:text-slate-200">
                I authorize the company and its designated screening partner to conduct criminal, employment, education, and drug screenings as permitted by company policy and applicable state laws.
              </span>
            </label>
          </div>
        )}

        <div className="pt-4 border-t border-slate-100 dark:border-slate-800 flex justify-end">
          <button
            type="submit"
            disabled={saving}
            className="h-11 px-6 rounded-xl bg-primary-600 hover:bg-primary-700 text-white text-sm font-bold inline-flex items-center gap-2 shadow-sm disabled:opacity-50 cursor-pointer"
          >
            {saving ? <Loader2 size={16} className="animate-spin" /> : <Save size={16} />}
            <span>{saving ? 'Saving...' : 'Save & Submit Pre-Onboarding'}</span>
          </button>
        </div>
      </form>

      <PdfESignModal
        isOpen={Boolean(eSignTarget)}
        onClose={() => setESignTarget(null)}
        title={eSignTarget?.signLabel || 'E-Sign Document'}
        subtitle={eSignTarget?.title || ''}
        pdfUrl={eSignTarget ? form.documents[eSignTarget.key] : ''}
        fileName={eSignTarget?.fileName || 'Signed_Document.pdf'}
        placement={eSignTarget?.placement || 'i9-section1'}
        defaultSignerName={form.i9Form.legalName || form.directDeposit.accountHolderName || ''}
        onSigned={async ({ url, signerName, signedAt }) => {
          if (!eSignTarget) return;
          const nextForm = {
            ...form,
            documents: { ...form.documents, [eSignTarget.key]: url },
            [eSignTarget.formKey]: {
              ...form[eSignTarget.formKey],
              signature: signerName,
              signedAt,
            },
          };
          setForm(nextForm);
          const res = await candidateAPI.savePreOnboarding(nextForm);
          if (res.data?.data?.onboarding) setOnboarding(res.data.data.onboarding);
          notify(`${eSignTarget.title} electronically signed and saved!`);
        }}
      />
    </div>
  );
}
