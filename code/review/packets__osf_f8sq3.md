# Review packet: osf_f8sq3

- cid: osf:f8sq3 | family: table | census format: generic:csv | device: unknown | licence: CC-BY-4.0 | census hours unknown | census participants unknown
- BIDS tree: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/work/osf_f8sq3/bids
- converter snapshot: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/7c18783a3b/scripts/fnirs_bids (commit 7c18783a3b)
- dataset config: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/7c18783a3b/scripts/fnirs_bids/configs/osf_f8sq3.json

## Gate report
```json
{
 "id": "osf_f8sq3",
 "validator": {
  "rc": 0,
  "errors": 0,
  "warnings": 197,
  "codes": {
   "warning:SIDECAR_KEY_RECOMMENDED": 126,
   "warning:JSON_KEY_RECOMMENDED": 64,
   "warning:EVENTS_TSV_MISSING": 7
  },
  "schema": "1.2.7",
  "validator": null
 },
 "roundtrip": {
  "n": 7,
  "ok": 7,
  "data_exact": 7,
  "n_times_ok": 7,
  "time_equal": 7,
  "mne_ok": 7
 },
 "events": {
  "expected": 0,
  "tsv": 0,
  "src_stim_rows": 0,
  "duplicate_rows": 0,
  "placeholder_rows": 0,
  "from_source_events_tsv": 0
 },
 "warnings": [],
 "privacy": {
  "n_files": 40,
  "findings": 0,
  "kinds": {},
  "tokens_checked": 0
 },
 "files": 40,
 "bytes": 70219096,
 "subjects": 1,
 "hours": 7.989,
 "verdict": "GATE_OK",
 "reasons": []
}
```
## Conversion report summary
- selected format table; formats seen {'table': 7, 'duplicates_by_fingerprint': 0}; selected 7; ok 7; fail 0; subjects 1 (census measured unknown); hours 7.989; subject rules {'config': 7}
- errors: 0
- first and last recordings (of 7):
  - {"bids": "sub-01/ses-1/nirs/sub-01_ses-1_task-yoga_nirs.snirf", "n_times_src": 23673, "n_times_out": 23673, "n_ch_src": 40, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 7.8125, "duration_s": 3030.14, "pos_dim": 0, "mne_ok": true, "notes": ["source/detector indices from the column names", "merged multi-stream export: only rows with the fNIRS signal columns filled are kept (rows of other streams dropped); time relative to the first kept row"], "types": {"NIRSCWAMPLITUDE": 40}}
  - {"bids": "sub-01/ses-2/nirs/sub-01_ses-2_task-yoga_nirs.snirf", "n_times_src": 29017, "n_times_out": 29017, "n_ch_src": 40, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 7.8125, "duration_s": 4585.86, "pos_dim": 0, "mne_ok": true, "notes": ["source/detector indices from the column names", "merged multi-stream export: only rows with the fNIRS signal columns filled are kept (rows of other streams dropped); time relative to the first kept row"], "types": {"NIRSCWAMPLITUDE": 40}}
  - {"bids": "sub-01/ses-3/nirs/sub-01_ses-3_task-yoga_nirs.snirf", "n_times_src": 36941, "n_times_out": 36941, "n_ch_src": 40, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 7.8125, "duration_s": 4736.64, "pos_dim": 0, "mne_ok": true, "notes": ["source/detector indices from the column names", "merged multi-stream export: only rows with the fNIRS signal columns filled are kept (rows of other streams dropped); time relative to the first kept row"], "types": {"NIRSCWAMPLITUDE": 40}}
  - {"bids": "sub-01/ses-6/nirs/sub-01_ses-6_task-yoga_nirs.snirf", "n_times_src": 30063, "n_times_out": 30063, "n_ch_src": 40, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 7.8125, "duration_s": 3848.06, "pos_dim": 0, "mne_ok": true, "notes": ["source/detector indices from the column names", "merged multi-stream export: only rows with the fNIRS signal columns filled are kept (rows of other streams dropped); time relative to the first kept row"], "types": {"NIRSCWAMPLITUDE": 40}}
  - {"bids": "sub-01/ses-7/nirs/sub-01_ses-7_task-yoga_nirs.snirf", "n_times_src": 30828, "n_times_out": 30828, "n_ch_src": 40, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 7.8125, "duration_s": 3949.95, "pos_dim": 0, "mne_ok": true, "notes": ["source/detector indices from the column names", "merged multi-stream export: only rows with the fNIRS signal columns filled are kept (rows of other streams dropped); time relative to the first kept row"], "types": {"NIRSCWAMPLITUDE": 40}}
- aggregates over recordings: {'data_exact': 7, 'time_equal': 7, 'mne_ok': 7, 'optodes_differ_from_first_run': 0, 'pos_dim_0': 7, 'events_from_reader_stim': 7}

## Tree (top level + first subject; tree total 40 files)
- .bidsignore
- .git
- .gitignore
- .nemar
- README
- code
- dataset_description.json
- participants.json
- participants.tsv
- sub-01
- sub-01/ses-4/nirs/sub-01_ses-4_coordsystem.json
- sub-01/ses-4/nirs/sub-01_ses-4_optodes.tsv
- sub-01/ses-4/nirs/sub-01_ses-4_task-yoga_channels.tsv
- sub-01/ses-4/nirs/sub-01_ses-4_task-yoga_nirs.snirf
- sub-01/ses-4/nirs/sub-01_ses-4_task-yoga_nirs.json
- sub-01/ses-7/nirs/sub-01_ses-7_coordsystem.json
- sub-01/ses-7/nirs/sub-01_ses-7_task-yoga_channels.tsv
- sub-01/ses-7/nirs/sub-01_ses-7_task-yoga_nirs.snirf
- sub-01/ses-7/nirs/sub-01_ses-7_optodes.tsv
- sub-01/ses-7/nirs/sub-01_ses-7_task-yoga_nirs.json
- sub-01/ses-1/nirs/sub-01_ses-1_coordsystem.json
- sub-01/ses-1/nirs/sub-01_ses-1_task-yoga_nirs.snirf
- sub-01/ses-1/nirs/sub-01_ses-1_optodes.tsv
- sub-01/ses-1/nirs/sub-01_ses-1_task-yoga_channels.tsv
- sub-01/ses-1/nirs/sub-01_ses-1_task-yoga_nirs.json

## dataset_description.json
```
{
  "Name": "The Ashtanga Vinyasa Yoga Data Set (fNIRS)",
  "BIDSVersion": "1.10.0",
  "DatasetType": "raw",
  "License": "CC-BY-4.0",
  "Authors": [
    "Dybvik, Henrikke",
    "Steinert, Martin"
  ],
  "ReferencesAndLinks": [
    "https://doi.org/10.17605/osf.io/f8sq3",
    "https://osf.io/f8sq3",
    "https://doi.org/10.3390/brainsci11060742"
  ],
  "GeneratedBy": [
    {
      "Name": "fnirs_bids converter (ieeg-discovery-agent, scripts/fnirs_bids)",
      "Version": "7c18783a3b",
      "CodeURL": "https://github.com/bruAristimunha/ieeg-discovery-agent/tree/fnirs-bids/scripts/fnirs_bids",
      "Description": "Conversion of the public release to BIDS-NIRS for a private NEMAR copy"
    }
  ],
  "SourceDatasets": [
    {
      "DOI": "doi:10.17605/osf.io/f8sq3",
      "URL": "https://osf.io/f8sq3"
    }
  ],
  "HowToAcknowledge": "Please cite the original data release and the associated paper (doi:10.3390/brainsci11060742)."
}

```
## participants.tsv
```
participant_id
sub-01

```
## participants.json
```
{
  "participant_id": {
    "Description": "BIDS subject label (source code kept when it is a plain code; otherwise replaced by p### to avoid identifying names)"
  }
}

```
## README
```
# The Ashtanga Vinyasa Yoga Data Set (fNIRS)

Private NEMAR copy of a public fNIRS data release, converted to BIDS-NIRS (BIDS 1.10, SNIRF). It is not for publication by this deposit; please obtain and cite the original release.

## Source

- Repository: osf (osf:f8sq3)
- Dataset DOI: https://doi.org/10.17605/osf.io/f8sq3
- URL: https://osf.io/f8sq3
- Creators (repository metadata): Dybvik, Henrikke; Steinert, Martin
- Publication year: 2023
- Licence stated by the source: CC-BY-4.0 (https://creativecommons.org/licenses/by/4.0/legalcode)
- Associated paper: doi:10.3390/brainsci11060742 (Real-World fNIRS Brain Activity Measurements during Ashtanga Vinyasa Yoga) [dataset config (reviewed)]

## Contents of this copy

- Recordings converted: 7 of 7 selected (table files in the release); subjects: 1; total duration: 7.989 h.
- fNIRS recording files found by the census, by format: {'table': 7}. Only the table files were converted.
- Other files in the release, not converted (file type: count, from the census inventory): {'wmv': 9, 'csv': 7, 'mp4': 6}. They stay available from the source repository.
- Tasks (BIDS task labels): yoga.
- BIDS channel types in the converted files (channel count over all runs): {'NIRSCWAMPLITUDE': 280}. channels.tsv units are n/a unless the SNIRF file states a dataUnit.

## Participants

- participants.tsv lists the 1 converted subjects. No per-subject demographic table was found in the release, so only participant_id is given.
- Paper text on participants (scope as stated in the paper, which may cover a subgroup or a larger sample than this release): "In total, seven (N = 7) yoga sessions were recorded from April to September 2020."

## Conversion

- signal tables were written to SNIRF 1.1. Raw light-intensity columns became CW amplitude channels (SNIRF dataType 1, one channel per source-detector pair and wavelength); values are unchanged. The tables carry no probe pair list, so source/detector indices are the channel numbers of the export (S<k>_D<k>), not optode identities; no positions are stored (optodes n/a).
- iMotions 8.1 merged multi-stream csv export per yoga session (data/session<k>-<date>.zip): '#' metadata block (25 or 28 lines), then one merged timeline of NIRx NIRS raw 760/850 nm (20 S-D pairs) + LSL EEG 250 Hz (+ Shimmer ECG in one session). Paper (PMC8229690): "a single-subject observational study was adopted, in which one participant practiced Ashtanga with a wearable fNIRS in their own apartment for a total of seven times" -> one subject, 7 sessions.
- Subject labels: plain source codes are kept; other source codes (names, initials, dates in folder names) are replaced by p###. The source-file -> BIDS mapping is kept by the depositor and not included.
- No signal was filtered, resampled, cropped or rescaled. The conversion was checked by re-reading every output SNIRF and comparing samples, time vector and channel list with the source file (all equal), and by counting events independently in the source.
- 7 of 7 converted files open with mne.io.read_raw_snirf (MNE-Python).
- Original files are not included under sourcedata/ in this copy (they keep acquisition dates and source folder names that this copy removes); they remain available from the source repository.
- Notes from the readers: merged multi-stream export: only rows with the fNIRS signal columns filled are kept (rows of other streams dropped); time relative to the first kept row; source/detector indices from the column names.

## Optode positions

- The converted recording files carry no optode positions. Probe layouts or positions kept in other files of the release (for example probeInfo.mat or layout files) are not converted; optodes.tsv lists the optodes with n/a coordinates.
- Census position class: (e) none.

## Events

- 0 events over all runs.
- The converted files carry no events. The iMotions export has slide/stimulus event columns (SlideEvent, StimType, SourceStimuliName); they are not converted, so there is no events.tsv.

## Known gaps

- time = (Frame - first Frame) x 0.128 s (7.8125 Hz, checked against the source ms Timestamp; the paper rounds it to 7.81 Hz); the iMotions merged-timeline Timestamp has repeated values for consecutive NIRS frames and is not used as the time vector.
- EEG (OpenBCI via LSL, 250 Hz), Shimmer ECG (512 Hz, one session), the videos (wmv/mp4) and the slide/stimulus event columns are not converted.
- session 1 was a pilot cut short by software issues (release README), hence its shorter recording.
- the '#' metadata block holds respondent name/ID and recording times: never copied.
- signal unit not stated -> n/a; optode placement given only as 10-5 labels in the release README (no coordinates).


```
## sample sub-01/ses-1/nirs/sub-01_ses-1_task-yoga_nirs.json
```
{
  "TaskName": "yoga",
  "SamplingFrequency": 7.8125,
  "NIRSChannelCount": 40,
  "NIRSSourceOptodeCount": 8,
  "NIRSDetectorOptodeCount": 7,
  "RecordingDuration": 3030.14,
  "RecordingType": "continuous",
  "Manufacturer": "NIRx",
  "ManufacturersModelName": "NIRSport"
}

```
## sample sub-01/ses-1/nirs/sub-01_ses-1_task-yoga_channels.tsv
```
name	type	source	detector	wavelength_nominal	units	status
S1_D1 760	NIRSCWAMPLITUDE	S1	D1	760.0	n/a	good
S1_D2 760	NIRSCWAMPLITUDE	S1	D2	760.0	n/a	good
S2_D1 760	NIRSCWAMPLITUDE	S2	D1	760.0	n/a	good
S2_D3 760	NIRSCWAMPLITUDE	S2	D3	760.0	n/a	good
S3_D2 760	NIRSCWAMPLITUDE	S3	D2	760.0	n/a	good
S3_D3 760	NIRSCWAMPLITUDE	S3	D3	760.0	n/a	good
S3_D4 760	NIRSCWAMPLITUDE	S3	D4	760.0	n/a	good
S4_D2 760	NIRSCWAMPLITUDE	S4	D2	760.0	n/a	good
S4_D4 760	NIRSCWAMPLITUDE	S4	D4	760.0	n/a	good
S4_D5 760	NIRSCWAMPLITUDE	S4	D5	760.0	n/a	good
S5_D3 760	NIRSCWAMPLITUDE	S5	D3	760.0	n/a	good
S5_D4 760	NIRSCWAMPLITUDE	S5	D4	760.0	n/a	good
S5_D6 760	NIRSCWAMPLITUDE	S5	D6	760.0	n/a	good
S6_D4 760	NIRSCWAMPLITUDE	S6	D4	760.0	n/a	good
S6_D5 760	NIRSCWAMPLITUDE	S6	D5	760.0	n/a	good
S6_D6 760	NIRSCWAMPLITUDE	S6	D6	760.0	n/a	good
S7_D5 760	NIRSCWAMPLITUDE	S7	D5	760.0	n/a	good
S7_D7 760	NIRSCWAMPLITUDE	S7	D7	760.0	n/a	good
S8_D6 760	NIRSCWAMPLITUDE	S8	D6	760.0	n/a	good
S8_D7 760	NIRSCWAMPLITUDE	S8	D7	760.0	n/a	good
S1_D1 850	NIRSCWAMPLITUDE	S1	D1	850.0	n/a	good
S1_D2 850	NIRSCWAMPLITUDE	S1	D2	850.0	n/a	good
S2_D1 850	NIRSCWAMPLITUDE	S2	D1	850.0	n/a	good
S2_D3 850	NIRSCWAMPLITUDE	S2	D3	850.0	n/a	good
S3_D2 850	NIRSCWAMPLITUDE	S3	D2	850.0	n/a	good
S3_D3 850	NIRSCWAMPLITUDE	S3	D3	850.0	n/a	good
S3_D4 850	NIRSCWAMPLITUDE	S3	D4	850.0	n/a	good
S4_D2 850	NIRSCWAMPLITUDE	S4	D2	850.0	n/a	good
S4_D4 850	NIRSCWAMPLITUDE	S4	D4	850.0	n/a	good
S4_D5 850	NIRSCWAMPLITUDE	S4	D5	850.0	n/a	good
S5_D3 850	NIRSCWAMPLITUDE	S5	D3	
```
## sample sub-01/ses-1/nirs/sub-01_ses-1_task-yoga_events.tsv
```

```
## sample sub-01/ses-1/nirs/sub-01_ses-1_optodes.tsv
```
name	type	x	y	z	template_x	template_y	template_z
S1	source	n/a	n/a	n/a	n/a	n/a	n/a
S2	source	n/a	n/a	n/a	n/a	n/a	n/a
S3	source	n/a	n/a	n/a	n/a	n/a	n/a
S4	source	n/a	n/a	n/a	n/a	n/a	n/a
S5	source	n/a	n/a	n/a	n/a	n/a	n/a
S6	source	n/a	n/a	n/a	n/a	n/a	n/a
S7	source	n/a	n/a	n/a	n/a	n/a	n/a
S8	source	n/a	n/a	n/a	n/a	n/a	n/a
D1	detector	n/a	n/a	n/a	n/a	n/a	n/a
D2	detector	n/a	n/a	n/a	n/a	n/a	n/a
D3	detector	n/a	n/a	n/a	n/a	n/a	n/a
D4	detector	n/a	n/a	n/a	n/a	n/a	n/a
D5	detector	n/a	n/a	n/a	n/a	n/a	n/a
D6	detector	n/a	n/a	n/a	n/a	n/a	n/a
D7	detector	n/a	n/a	n/a	n/a	n/a	n/a

```
## sample sub-01/ses-1/nirs/sub-01_ses-1_coordsystem.json
```
{
  "NIRSCoordinateSystem": "Other",
  "NIRSCoordinateUnits": "n/a",
  "NIRSCoordinateSystemDescription": "The source file stores no optode positions; optodes.tsv coordinates are n/a."
}

```
