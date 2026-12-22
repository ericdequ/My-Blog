// Live wildlife observations for the AnimalGo dex — proxies the iNaturalist API
// (free open data) server-side and returns the MapExplorer contract.
import { buildInatAnimalsUrl, normalizeInatAnimals } from '@/lib/map/inaturalist'

export default async function handler(req, res) {
  const bbox = req.query.bbox
  // Four numbers and nothing else. Text from the address bar must never become part of the
  // request this route sends on.
  if (bbox !== undefined && !/^-?\d{1,3}(\.\d{1,8})?(,-?\d{1,3}(\.\d{1,8})?){3}$/.test(String(bbox))) {
    res.setHeader('Cache-Control', 'no-store')
    return res.status(400).json({ error: 'bbox must be four numbers', points: [] })
  }
  try {
    const signal = AbortSignal.timeout(10000)
    const upstream = await fetch(buildInatAnimalsUrl(bbox), {
      signal,
      headers: {
        'User-Agent': 'rics-notebook-map/1.0 (https://www.rics-notebook.com)',
        Accept: 'application/json',
      },
    })
    if (!upstream.ok) throw new Error('inat ' + upstream.status)
    const json = await upstream.json()
    if (!json || json.error || !Array.isArray(json.results))
      throw new Error('inat invalid response')
    res.setHeader(
      'Cache-Control',
      'public, max-age=60, s-maxage=43200, stale-while-revalidate=604800'
    )
    res.status(200).json(normalizeInatAnimals(json))
  } catch (e) {
    res.setHeader('Cache-Control', 'no-store')
    res.status(200).json({ error: String(e.message || e), points: [] })
  }
}
