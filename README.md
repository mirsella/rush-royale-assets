# com-my-defense-129053-74385877-5ad66b4f7b25b9b7203b4fe271fb3d90 local asset dump

This dump was extracted from an APKPure XAPK bundle and its nested Android split APKs.

## Scope

- Package: `None`
- Version: `None`
- Source XAPK: `com-my-defense-129053-74385877-5ad66b4f7b25b9b7203b4fe271fb3d90.apk`
- Nested APKs: `work/extracted/xapk/*.apk`
- Decoded Unity exports: flat top-level folders in this dump

## Browse layout

- `models/`: flat OBJ mesh exports
- `previews/models/`: MP4 turntable previews for mesh exports
- `sprites/`, `textures/`, `audio/`, `text/`, `materials/`, `fonts/`, `shaders/`: decoded Unity assets
- `metadata/`: animation, animator, atlas, prefab, MonoBehaviour, avatar, cubemap, and typetree JSON
- `raw/`: useful non-Unity Android media/config assets copied from split APKs
- `recovered/`: second-pass exports for objects UnityPy could not normally decode
- `reports/path_index.json`: flat filename index with source paths and categories

## Decoded Unity assets

- `27981` Unity sprites
- `5343` Unity textures
- `1774` Unity audio samples
- `4` Unity text assets
- `279` Unity material JSON files
- `134` Unity shader/metadata files
- `14` Unity mesh OBJ files
- `17` Unity fonts
- `3328` Unity animation metadata files
- `29` Unity animator metadata files
- `1890` Unity sprite atlas metadata files
- `6427` container-indexed prefab metadata files
- `226` container-indexed MonoBehaviour metadata files

## Raw Android assets copied

- `8` raw `configs` files
- `4` raw `fonts` files
- `1064` raw `images` files
- `2` raw `raw` files
- `1467` raw `text` files

## Second-pass failure recovery

- `1` recovered failed `shader` objects

## Model previews

- Discovered models: `14`
- Rendered previews: `14`
- Skipped existing previews: `0`
- Render failures: `0`
- Preview report: `previews/models/render_report.json`

## Reports

- `reports/summary.json`: extraction counts, source stats, package metadata, and notes
- `reports/errors.json`: `1` remaining decode/copy failures
- `reports/path_index.json`: all public files plus detailed Unity/raw/preview provenance

## Extraction script

- Script: `scripts/extract_unity_xapk_assets.py`
- Runtime: `.venv-krb` with UnityPy

## Notes

- Native libraries, dex bytecode, signatures, and raw Unity container bundles are intentionally excluded from the public dump.
- Text outputs redact Google API-key-shaped strings before writing.
- Filenames are flattened by joining useful source path segments with `__`; this trades nested folders for longer but easier-to-scan names.
- Container-indexed `GameObject` and `MonoBehaviour` exports preserve useful prefab/config metadata without dumping every scene component.
- Failed Unity objects get a second-pass recovery under `recovered/`, including typetrees, extracted strings, and shader chunk analysis where possible; raw/decompressed shader binaries are omitted from the public dump.
