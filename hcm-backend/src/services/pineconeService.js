const { Pinecone } = require('@pinecone-database/pinecone');

const cleanPineconeKey = (process.env.PINECONE_API_KEY || '').replace(/^"|"$/g, '').trim();
const pc = cleanPineconeKey ? new Pinecone({ apiKey: cleanPineconeKey }) : null;

const indexName = process.env.PINECONE_INDEX || 'hcm-enterprise';

class PineconeService {
  static getIndex() {
    if (!pc) return null;
    return pc.index(indexName);
  }

  /**
   * Upserts text chunks with their embeddings into Pinecone.
   * @param {Array} vectors - Array of objects: { id, values: [embedding], metadata: { text, source, ... } }
   */
  static async upsertVectors(vectors) {
    if (!vectors || vectors.length === 0 || !pc) return;
    try {
      const index = this.getIndex();
      if (!index) return;
      await index.upsert(vectors);
    } catch (err) {
      console.warn('[PineconeService] Upsert skipped:', err.message);
    }
  }

  /**
   * Queries Pinecone for similar vectors with optional metadata filters.
   * @param {Array} queryEmbedding - The embedding vector of the search query.
   * @param {number} topK - Number of results to return.
   * @param {Object} filter - Metadata filters to apply (e.g. { tenantId: '...' }).
   */
  static async queryVector(queryEmbedding, topK = 3, filter = null) {
    if (!pc) return [];
    try {
      const index = this.getIndex();
      if (!index) return [];
      const queryParams = {
        vector: queryEmbedding,
        topK,
        includeMetadata: true,
      };
      if (filter) {
        queryParams.filter = filter;
      }
      const queryResponse = await index.query(queryParams);
      return queryResponse.matches || [];
    } catch (err) {
      // Graceful fallback if Pinecone index is not initialized or unreachable
      return [];
    }
  }
}

module.exports = PineconeService;
