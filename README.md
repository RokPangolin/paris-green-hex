# Where Greater Paris Is Green

**Live map:** https://rokpangolin.github.io/paris-green-hex/

How green is each part of Greater Paris in summer, and how does that compare with how much of it is under buildings? This web map divides the Métropole du Grand Paris (Paris and 129 surrounding communes, 815 km²) into hexagons about 350 m across and colors each one by both measures at once.

- Across the Métropole, 42.3% of land is green in summer and 20.4% is under buildings.
- Inside Paris, the 2e is the least green arrondissement at 3.6%. The 12e (56.3%) and 16e (55.2%) are the greenest because they include the Bois de Vincennes and the Bois de Boulogne.
- Vegetation per resident runs from 65 m² in the 12e to 1.8 m² in the 2e.

## Method

1. **Summer greenness.** A per-pixel median of the clearest Sentinel-2 Level-2A scenes from June 1 to August 31, 2026 (24 scenes, tiles 31UDQ and 31UDP), at 10 m. Clouds and shadows are masked with the scene classification layer. A pixel counts as green when its NDVI is 0.4 or more: trees, lawns, parks, cemeteries, gardens and green roofs, public or private.
2. **Water.** Mapped water areas from Overture Maps (from OpenStreetMap) are taken out of each hexagon's land. The imagery isn't used for water because Paris's zinc roofs read like water in NDVI.
3. **Buildings.** 1.8 million Overture Maps building footprints. Each hexagon's building share is footprint area over land area.
4. **Hexagons.** H3 resolution 9 (about 0.1 km²), with resolution 8 (about 0.7 km²) for zoomed-out views.
5. **Classes.** Each measure is split into thirds across all hexagons: green at 28.1% and 49.9%, buildings at 14.4% and 24.2%. The two together give the 3 x 3 color scheme, checked so every pair of colors stays distinct for red-green color-blind viewers.

## Files

- `index.html`: the map page (MapLibre GL JS).
- `green_hex.pmtiles`: all the map data in one vector tile file (hexagons, commune and arrondissement outlines, water, labels), built with GDAL.
- `maplibre-gl.js`, `maplibre-gl.css`, `pmtiles.js`: local copies of the map libraries.

The data pipeline (Sentinel-2 download, NDVI composite, hexagon summaries and tile build) runs in Python with pystac-client, rasterio, DuckDB, h3, GeoPandas and GDAL.

## Sources

- Imagery: contains modified Copernicus Sentinel data 2026, via Element 84 Earth Search.
- Buildings and water: © OpenStreetMap contributors, Overture Maps Foundation (ODbL), release 2026-11-18.0.
- Boundaries and population: geo.api.gouv.fr (IGN, INSEE).
- Basemap: OpenFreeMap, © OpenStreetMap contributors.

Map by Deron Bennett.
