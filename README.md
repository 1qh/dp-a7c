# dp-a7c

The defect maps of one camera body, a Sony ILCE-7C, kept here because they are the one thing `dp` cannot rebuild without the frames they came from.

## Holds

| File | Sites | Serves |
|---|---|---|
| `maps/SONY ILCE-7C.npz` | 2389 | `dp shoot`, `dp emit`: the sensor map, judged and accepted |
| `maps/SONY ILCE-7C 3840x2160p24.video.npz` | 3434 | `dp editor`, `dp video` on native 4K clips |
| `maps/SONY ILCE-7C 7680x4320p24.video.npz` | 6900 stored, 13739 served | the same clips with Super Scale 2x on |
| `evidence/signsum.npz` | every candidate | `dp confirm`: the sign evidence, so a threshold question costs seconds rather than a pass over the raws |

## MUST
- Run `sh install.sh` after `dp` is installed on a machine. Why: dp finds a map only in its own store, and the script refuses unless dp serves every file.
- Commit a map here the moment `dp build`, `dp confirm` or `dp video-build` changes it. Why: the store is local disk, and this repo is its only off-machine copy.
- Keep the video masks mask-ONLY. Why: their per-pixel evidence costs megabytes, nothing reads it back, and `dp video-build` recreates it.

## Pitfall
- An upscaled mode is served by the native mask scaled by the factor, unioned with whatever was learned, so the count `dp map-list` reports is larger than the file holds.
