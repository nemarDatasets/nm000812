VERDICT: FIX

# QA review: osf_f8sq3 (lane 7, rv_05, 2026-11-05)

## Summary
iMotions 8.1 merged csv exports (7 yoga sessions, one participant, NIRx NIRSport raw 760/850 nm, 20 S-D pairs) converted with the
table reader (snapshot 71647ea65d): 7/7 runs, 1 subject, 7 sessions, GATE_OK. Data columns and row selection look right, but the
time vector uses the rounded paper rate 7.81 Hz, while the source's own millisecond timestamps give 7.8125 Hz (the NIRSport rate);
the gate cannot detect this because the time is built by the reader itself. README also contradicts the release on the paper,
optode identities and events.

## Findings

P1-1. Wrong sampling rate / time vector. Config table.time_scale = 0.12804097 s (= 1/7.81, configs/osf_f8sq3.json). Source
check, session1 zip csv, NIRS-filled rows: 23,673 rows, Frame 4811 -> 28483, Timestamp 575.5 ms -> 3,030,603.7 ms, i.e.
(Frame span)/(Timestamp span) = 7.81247 Hz. 7.8125 Hz = 62.5 Hz / 8 sources is the NIRSport rate; the paper/README "7.81 Hz" is
that value rounded. With 7.81 the time axis stretches by 0.03 %: ~0.9 s at the end of session 1, ~1.5 s at the end of the 4738 s
session 3, so it drifts against the release's video/EEG timestamps (release README: csv "timestamps [ms] should correspond with
the videos"). SamplingFrequency 7.81 in every _nirs.json is wrong for the same reason. The round-trip "time_equal" compares the
reader's own time with the SNIRF, so it is not evidence here.
Fix: `time_scale: 0.128` with evidence (Frame/Timestamp ratio 7.81247 Hz over 23,673 frames of session 1; NIRSport 62.5 Hz / 8
sources); update the known_gaps time line.

P2-2. README Conversion text is false for this dataset: "The tables carry no probe pair list, so source/detector indices are the
channel numbers of the export (S<k>_D<k>), not optode identities". The columns are named "760: Source s - Detector d" (reader note
"source/detector indices from the column names"), i.e. NIRx optode numbers, and the release README (00_README_v_2.txt line 34) maps
them to 10-5 positions (S1 F3, S2 AF7, ... D7 F6). README "Optode positions"/known gaps ("no optode positions in the export") do not
mention that placement. Fix: `coord_description` stating the 10-5 labels from the release README (no coordinates invented); code fix
of the generic sentence when pair_regex gives real optode numbers (NEEDS_CODE).

P2-3. Paper status contradicted: README lists doi:10.3390/brainsci11060742 as "Candidate paper (census link probable, not
confirmed)" and Known gaps says "no associated paper identified", while config table_note quotes it (PMC8229690) and the release
README reproduces its Methods text. Fix: `paper_doi: "10.3390/brainsci11060742"` with that evidence.

P2-4. README Events says "The fNIRS files of this release carry no event markers", but the csv has SlideEvent/StimType/
SourceStimuliName columns and known gaps says "slide/stimulus event columns are not converted". Fix: `events_note` saying event
columns exist in the iMotions export and are not converted (content not checked), instead of "no event markers".

P3-5. Release README facts not carried: session 1 was a pilot cut short (~50 min, matches 3031 s), EEG 250 Hz (OpenBCI) and ECG
512 Hz (Shimmer, one session) and videos (wmv/mp4) left out. Fix: one known_gaps line citing 00_README_v_2.txt.

## Checks performed
- gate_report: validator 0 errors (7 EVENTS_TSV_MISSING warnings, expected), round trip 7/7 exact, privacy 0/40.
- Config: include_regex selects the 7 session zips; session_regex -> ses-1..7 from session<k>; subject_label 01 (single
  subject per paper/README "single-subject observational study"); pair_regex/kind_map give 20 pairs x 2 wavelengths = 40 ch.
- SNIRF h5py read of all 7 files: metaDataTags units + NIRx/NIRSport, SubjectID 01, dates unknown; time from 0 in steps 0.128041;
  n_times 23,673-36,941; durations 3031-4738 s (7.99 h).
- Source: session1 csv streamed (Frame/Timestamp of NIRS-filled rows), release README read (rate, optode placement, sessions).
- Privacy: grep of README/json/tsv for the session dates in zip names: none; '#' respondent block not copied (metaDataTags clean).
- dataset_description: CC-BY-4.0 (census), authors = OSF creators, DOI 10.17605/osf.io/f8sq3.

## Not covered
- Frame continuity in sessions 2-7 (config evidence says consecutive; only session 1 checked here).
- Content of the slide/stimulus event columns; EEG/ECG streams.
- Value-level check of one SNIRF column against the csv (gate round trip trusted).

## NEEDS_CODE
- dataset_text: the "tables carry no probe pair list ... not optode identities" sentence must not be emitted when pair_regex
  extracts source/detector numbers from the column names (P2-2).
- gate: when the time vector is synthesised from a counter x time_scale, compare with any source timestamp column and report the
  rate ratio (here 7.8125 vs 7.81) instead of counting time_equal as verified.

## PROPOSED_CONFIG
```json
{
 "reader": "table",
 "include_regex": "data/session\\d+-[0-9-]+\\.zip!.*\\.csv$",
 "subject_label": "01",
 "session_regex": "^session(\\d+)-",
 "task": "yoga",
 "paper_doi": "10.3390/brainsci11060742",
 "table": {
  "kind": "csv",
  "sep": ",",
  "header": true,
  "header_comment": "#",
  "time_col": "Frame",
  "time_scale": 0.128,
  "keep_filled_rows": true,
  "columns": "^(?:760|850): Source \\d+ - Detector \\d+$",
  "pair_regex": "Source (\\d+) - Detector (\\d+)$",
  "kind_map": {"raw:760": "^760: ", "raw:850": "^850: "},
  "kind_source": "column names '760: Source <s> - Detector <d>' / '850: Source <s> - Detector <d>' for 20 source-detector pairs (lane 7 tables inspection fb-l7t2-insp-0624, inspect/insp_t2_osf_f8sq3.txt; '#Sensor info,External Events API NIRx NIRS (v1)'); paper Brain Sci 2021, 11:742 (PMC8229690): \"fNIRS data were sampled at 7.81 Hz by NIRSport (NIRx Medical Technologies, Berlin, Germany) with 8 sources and 8 detectors at two wavelengths (760 and 850 nm)\"",
  "time_source": "NIRS 'Frame' counter (consecutive per NIRS sample, no repeats; Job fb-l7e-insp2-0824) x 0.128 s: the source ms Timestamp gives 7.81247 Hz over 23,673 frames of session 1 (Frame 4811-28483 over 575.5-3,030,603.7 ms; review rv_05), i.e. the NIRSport rate 62.5 Hz / 8 sources = 7.8125 Hz, which the paper rounds to 7.81 Hz. The Timestamp itself is not used as the time vector because 166 of 23,673 NIRS rows of session 1 repeat the previous row's value (merged-timeline delivery jitter)"
 },
 "sidecar_meta": {"ManufacturerName": "NIRx", "Model": "NIRSport"},
 "coord_description": "No optode coordinates in the export. The release README (00_README_v_2.txt) states the 10-5 placement on an EASYCAP 128-channel layout: sources S1 F3, S2 AF7, S3 AF3, S4 Fz, S5 Fpz, S6 AF4, S7 F4, S8 AF8; detectors D1 F5, D2 F1, D3 Fp1, D4 AFz, D5 F2, D6 Fp2, D7 F6.",
 "events_note": "The iMotions export has slide/stimulus event columns (SlideEvent, StimType, SourceStimuliName); they are not converted, so there is no events.tsv.",
 "table_note": "iMotions 8.1 merged multi-stream csv export per yoga session (data/session<k>-<date>.zip): '#' metadata block (25 or 28 lines), then one merged timeline of NIRx NIRS raw 760/850 nm (20 S-D pairs) + LSL EEG 250 Hz (+ Shimmer ECG in one session). Paper (PMC8229690): \"a single-subject observational study was adopted, in which one participant practiced Ashtanga with a wearable fNIRS in their own apartment for a total of seven times\" -> one subject, 7 sessions.",
 "known_gaps": [
  "time = (Frame - first Frame) x 0.128 s (7.8125 Hz, checked against the source ms Timestamp; the paper rounds it to 7.81 Hz); the iMotions merged-timeline Timestamp has repeated values for consecutive NIRS frames and is not used as the time vector",
  "EEG (OpenBCI via LSL, 250 Hz), Shimmer ECG (512 Hz, one session), the videos (wmv/mp4) and the slide/stimulus event columns are not converted",
  "session 1 was a pilot cut short by software issues (release README), hence its shorter recording",
  "the '#' metadata block holds respondent name/ID and recording times: never copied",
  "signal unit not stated -> n/a; optode placement given only as 10-5 labels in the release README (no coordinates)"
 ]
}
```
