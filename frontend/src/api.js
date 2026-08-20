import axios from 'axios'

// Priority: 1) window.__REACT_APP_API_URL (runtime injection)
//           2) build-time process.env.REACT_APP_API_URL
//           3) when frontend served from a non-localhost host, derive host:9000
//           4) fallback to localhost:9000 for local dev
const runtimeApi = typeof window !== 'undefined' && window.__REACT_APP_API_URL
const buildApi = process.env.REACT_APP_API_URL
const inferredApi = (typeof window !== 'undefined' && window.location && window.location.hostname && window.location.hostname !== 'localhost')
  ? `${window.location.protocol}//${window.location.hostname}:9000`
  : null

export const API_BASE = runtimeApi || buildApi || inferredApi || 'http://localhost:9000'

const api = axios.create({
  baseURL: API_BASE,
})

export default api
