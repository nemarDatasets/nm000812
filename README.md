# The Ashtanga Vinyasa Yoga Data Set (fNIRS during home practice, one participant)

This BIDS-NIRS release contains raw fNIRS intensity measurements from one participant practicing Ashtanga Vinyasa yoga at home. The seven SNIRF files cover all seven sessions, totaling 7.9893 hours. The first session was a pilot shortened by software problems.

## Source

Henrikke Dybvik and Martin Steinert, *The Ashtanga Vinyasa Yoga Data Set*, [OSF](https://osf.io/f8sq3), DOI [10.17605/osf.io/f8sq3](https://doi.org/10.17605/osf.io/f8sq3). Source version 1 refers to the first file version of each of the seven session archives in the OSF data folder. The recordings are distributed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

Please cite the dataset and the associated paper by Dybvik and Steinert (2021), [Real-World fNIRS Brain Activity Measurements during Ashtanga Vinyasa Yoga](https://doi.org/10.3390/brainsci11060742).

## Scope and conversion

The label `task-yoga` denotes the home practice. Sessions 1 through 7 follow the numbering of the OSF archives. Each session contains one continuous recording converted from the fNIRS columns of an iMotions table. The source archives, 15 video files (nine WMV and six MP4), including home-practice videos, EEG and ECG streams, stimulus columns, source documents and paper PDF are excluded from this revision. There are no event tables or supplementary media.

The NIRx NIRSport recorded at 7.8125 Hz (reported as 7.81 Hz in the paper). Elapsed time is the difference from the first fNIRS frame number multiplied by 0.128 seconds. The converter retained the original sampling rate and missing values without filtering or rescaling. Five recordings contain missing samples in some channels.

Each recording has 40 continuous-wave amplitude channels from 20 source–detector pairs at 760 and 850 nm. The paper describes an eight-source, eight-detector device. The exported pairs use eight sources and seven detectors, which are the counts in the sidecars. The source and detector indices come from the column headers. Intensity units are unspecified. The SNIRF files use NaN for unknown coordinates and the optode tables use n/a.

## Supporting files

The `code/` directory contains analysis and pipeline scripts and historical quality checks. The conversion scripts are not part of this release. The montage derivative under `derivatives/fnirs-montage/` describes template placements based on the paper. These coordinates were not measured on the participant. The signal quality report is in `derivatives/neuralreport/report.html`.

## Ethics and consent

The OSF README and paper state:

> The study was conducted in accordance with the Declaration of Helsinki, and approved by the Norwegian Centre for Research Data (NSD) (reference: 124330).

> Informed consent was obtained from all participants involved in the study.
