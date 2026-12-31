[![DOI](https://img.shields.io/badge/DOI-10.82901%2Fnemar.nm000931-blue)](https://doi.org/10.82901/nemar.nm000931)

# pWM-adults (Benavides-Varela, 2024): fNIRS of 38 adults during a phonological working memory task


## Overview and scope of this NEMAR deposit

This repository is a curated BIDS-NIRS (`BIDSVersion` `1.10.0`, SNIRF) release derived from the public dataset "pWM-adults" (`10.25430/researchdata.cab.unipd.it.00001405`, Version `2024-10-23`, https://researchdata.cab.unipd.it/1405/). This BIDS-NIRS conversion includes 38 continuous-wave fNIRS SNIRF recordings (`task-pWMAd`, 156 channels across two wavelengths at 5.20833 Hz; `MeasurementDate` and `MeasurementTime` are the placeholders 1985-01-01 and 00:00:00 in all 38 SNIRF files). The original upstream archive and auxiliary non-BIDS files are not included in this repository and remain documented via the upstream Research Data Unipd DOI.

## Source and citation

- **Source title**: pWM-adults
- **Source dataset DOI**: https://doi.org/10.25430/researchdata.cab.unipd.it.00001405
- **Source URL**: https://researchdata.cab.unipd.it/1405/
- **Pinned source version**: `2024-10-23`
- **Creators (repository metadata)**: Benavides-Varela, Silvia
- **Licence**: `CC-BY-4.0`
- **How to cite**: Please cite Benavides-Varela, Silvia (2024). "pWM-adults" (Research Data Unipd, Version 2024-10-23, https://doi.org/10.25430/researchdata.cab.unipd.it.00001405).

## Dataset summary (measured at HEAD)

- **Modality**: Functional near-infrared spectroscopy (`nirs`, continuous-wave SNIRF)
- **Subjects**: 38 (`sub-01`, `sub-03`–`sub-21`, and `sub-23`–`sub-40`; `participants.tsv` has one row for each)
- **Sessions**: 0 session labels; each subject has one recording directly under `sub-*/nirs/`.
- **SNIRF recordings**: 38 files (`36.10` hours total), one for each subject listed above.
- **BIDS task labels**: `pWMAd` (see `task-pWMAd_events.json`)
- **Channels per recording**: every one of the 38 recordings has exactly 156 optical channels (2 wavelengths): `sub-01`, `sub-03`–`sub-21`, and `sub-23`–`sub-40` each have 156.
- **Sampling frequency**: every one of the 38 recordings has exactly `5.20833` Hz: `sub-01`, `sub-03`–`sub-21`, and `sub-23`–`sub-40` each declare `5.20833` in its `*_nirs.json`.
- **Per-recording facts**: `sub-01=156/5.20833`, `sub-03=156/5.20833`, `sub-04=156/5.20833`, `sub-05=156/5.20833`, `sub-06=156/5.20833`, `sub-07=156/5.20833`, `sub-08=156/5.20833`, `sub-09=156/5.20833`, `sub-10=156/5.20833`, `sub-11=156/5.20833`, `sub-12=156/5.20833`, `sub-13=156/5.20833`, `sub-14=156/5.20833`, `sub-15=156/5.20833`, `sub-16=156/5.20833`, `sub-17=156/5.20833`, `sub-18=156/5.20833`, `sub-19=156/5.20833`, `sub-20=156/5.20833`, `sub-21=156/5.20833`, `sub-23=156/5.20833`, `sub-24=156/5.20833`, `sub-25=156/5.20833`, `sub-26=156/5.20833`, `sub-27=156/5.20833`, `sub-28=156/5.20833`, `sub-29=156/5.20833`, `sub-30=156/5.20833`, `sub-31=156/5.20833`, `sub-32=156/5.20833`, `sub-33=156/5.20833`, `sub-34=156/5.20833`, `sub-35=156/5.20833`, `sub-36=156/5.20833`, `sub-37=156/5.20833`, `sub-38=156/5.20833`, `sub-39=156/5.20833`, `sub-40=156/5.20833` (each pair is `channel_count/sampling_rate_hz`).
- **Measurement dates:** `MeasurementDate=1985-01-01` and `MeasurementTime=00:00:00` in the 38 SNIRF files are placeholders, not recording times.
- **Ethics**: `dataset_description.json` records: “The study was approved by the Ethics Committee for research in psychology at our University”. No protocol number is asserted here because protocol 5121 is not verified by the repository’s source materials.

## Quality-control derivatives

- `derivatives/neuralreport/` contains the 4-file automated BIDS quality-control summary (`dataset_description.json`, `README.md`, `summary.json`, and `report.html`) tracked in regular Git under the dataset's `CC-BY-4.0` licence; `derivatives/fnirs-montage/` holds optode montage coordinates.

## Conversion and provenance notes

- Continuous-wave optical time-series samples, time vectors, optode/probe coordinates, and event onsets/durations were converted to BIDS-NIRS SNIRF without filtering, resampling, or rescaling (`code/` documents the conversion scripts).

## Directory layout

- `LICENSE`, `README`, `CHANGES`, `.bidsignore`, and `dataset_description.json` — deposit metadata and documentation.
- `participants.tsv`, `participants.json`, and `task-pWMAd_events.json` — participant table, column metadata, and root event definitions.
- `sub-*/nirs/` — 38 subject directories, each with one SNIRF recording and its NIRS JSON, channels, events, optodes, and coordinate-system sidecars.
- `code/` — conversion, processing, and quality-control source files and summaries; `code/README` lists the tracked files.
- `derivatives/fnirs-montage/` — optode montage derivative; `derivatives/neuralreport/` — four-file quality-control derivative.

## Experiment

This dataset contains **38 adult fNIRS recordings** from the **pWM-adults** (phonological working memory in adults) study (Research Data Unipd, `https://doi.org/10.25430/researchdata.cab.unipd.it.00001405`). Continuous-wave fNIRS recordings (`task-pWMAd`, `run-1`) are provided in BIDS-NIRS SNIRF format. Refer to the upstream dataset record and associated publication for full stimulus, condition, and procedure details.

## Channel quality

- Seven channels in two recordings are marked `bad`, with the reason in `status_description`: `S6_D20` at both wavelengths and `S18_D13`, `S18_D14`, `S18_D16` and `S18_D27` at 760 nm in `sub-10`, and `S18_D27` at 760 nm in `sub-09`. They receive too little light, and neither of two tests finds a heartbeat.
- Three more are weak and stay `good`, because the heartbeat test does not work in these recordings: `S18_D13 760` in `sub-08`, `S18_D27 760` in `sub-08`, `S18_D16 760` in `sub-09`.
- In all 38 recordings, `S21_D29` holds exactly the same data as `S9_D24`, at both wavelengths. Do not count the two as independent channels.

## SNIRF stimulus groups

Each of the 38 SNIRF files preserves duplicate upstream `stim` groups (e.g., `stim010` and `stim10` with identical data; 474 groups for 237 names, of which 191 hold a `0.0` placeholder row). The companion `*_events.tsv` sidecars are deduplicated (e.g., 512 rows in `sub-01`), so readers should prefer `*_events.tsv` over raw SNIRF `stim` groups.
