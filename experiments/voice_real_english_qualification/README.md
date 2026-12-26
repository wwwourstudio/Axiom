# Real-English voice research qualification (not a release)

This additive research record reports original bounded experiments on actual speech pairs. No voice engine installation, release weights, donor identity imitation, speech output, natural transcription claim, or changes to Axiom runtime. All four experiments remain **unpromoted**. Both held-out cohorts have been consumed; do not reuse them as fresh evaluation. No external pretrained model was used in these experiments.

## Source, consent and cost

Official [AlephTTS-data dataset card](https://huggingface.co/datasets/alejandro-hp/AlephTTS-data) and [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/). The source card reports recordings made and published by the speaker with consent for speech research, and CC0 for all audio and our selected conversational / stream_lines transcript categories. Separately licensed CMU ARCTIC prompts, custom category, musical references, identity references and mismatched prompts were excluded. We honor the source's request against impersonation/deception and synthetic-output labeling. This is read speech from one speaker, not private conversations or independent speakers. Source preprocessing is documented by its publisher; our models did not use the publisher's pretrained weights.

The independently admitted 60 matched clips comprised 18,913,598 audio bytes, 366,551 metadata bytes and 222.4 seconds. Another 12 fresh matched clips comprised 3,539,598 audio bytes and 41.152 seconds. Total 72 clips, 22,453,196 speech audio bytes, 263.552 seconds; each local FLAC header, size and SHA verified, with distinct normalized transcripts. Original split 36 train/12 development/12 test. STT v2 explicitly used the previously consumed original 12 test as training, making 48/12/12 on the fresh cohort. Acoustic forecast used original 36/12 and fresh 12, excluding original spent 12 test. Prosody used original split, with 3 train and 2 development clips excluded by periodicity guard: usable 33/10/12.

No paid provider calls, external GPU, dependency installation or additional cloud-provider charges initiated. Existing local NumPy/SciPy and ffmpeg. STT v1 model fit 6.387 s, v2 fit 3.532 s and 2.687 s; prosody local run 6.895 s; acoustic forecast local run 5.444 s. These timings have differing scopes, not additive end-to-end wall time, data/transfer cost or electricity measurements.

No audio, raw transcripts, private manifest, decoded text, clip IDs, trained weights, machine paths, connection credentials or donor identity included. Private manifest fingerprints in the exact STT code are opaque integrity identifiers, not the manifests themselves. No automated download code and no model output artifacts.

## Aggregate research results (not promoted)

| Experiment | Baseline | Outcome | Gate |
| --- | --- | --- | --- |
| STT v1, compact character CTC, 12 initial test clips | Nearest training utterance 86.81% CER,107.95% WER; blank100%/100% | CER71.02%, WER101.99% (517/728 char edits,154/151 word edits), 0 exact | Fail: WER worse than blank |
| STT v2 originally selected via development, 12 fresh test clips | Nearest train 91.47% CER,119.18% WER; blank100%/100% | CER70.84%, WER100.68% (515/727,147/146), 0 exact | Fail |
| STT v2 wider-context comparison | Same fresh baselines | CER71.39%, WER99.32%, 0 exact | Not selected via dev; one-word improvement over blank, insufficient |
| Text-conditioned prosody, original 12 test clips | 0.981236 normalized MSE | Selected tanh1.112900 and offline contextual bandit1.112900; ridge1.147558, RBF1.241881 | Fail composite baseline |
| Next-10ms relative broad-band spectral-envelope forecast, 12 fresh clips/3,547 overlapping frames | Dev-selected persistence baseline clip-equal MSE15.894418 dB², RMSE3.986780 dB | Ridge residual MSE13.440825 dB², RMSE3.666173 dB; **15.4368% MSE reduction**, paired clip-resampling exploratory 95% delta interval [-2.8139,-2.0059] dB² | Narrow primitive only; no promotion |

STT CER/WER are lower-is-better normalized edit rates (insertion errors can yield WER over 100%). The predetermined lexical checks detected zero cross-split exact, word-multiset or <=15% normalized character-edit near matches, which is not proof of semantic sentence groups or different speakers. All clips share one speaker; the forecast uses correlated overlapping frames, so clip-resampled intervals are not independent-speaker confidence intervals. Prosody isolated-component reductions and the acoustic gain do not qualify text-conditioned waveforms, naturalness, intelligibility, arbitrary pronunciation, or distinct voice identity. No waveform was generated.

## Source-only verification, limitations

The four subdirectories preserve original prior-run source and aggregate evidence byte-for-byte. Eight STT unit test groups, and six aggregate/synthetic controls, rerun successfully without real-data access. No repeat fitting or tuning on spent tests. Evidence JSONs are prior observations, not weights or proof of current runtime. The source runners are research references only for already authorized and integrity-checked local inputs; they are not hardened against untrusted manifests, are not production APIs, and must not be executed with arbitrary inputs. Existing original prosody/acoustic scripts accept a supplied private corpus directory and may write aggregate outputs there when explicitly rerun, which is not part of this review. Do not use optimized Python mode to bypass research assertions.

Tests requiring no corpus: run the two STT unit test modules in their individual directories using Python's unittest and run test_recorded_evidence.py from this experiment root. Setup requires already available NumPy/SciPy; ffmpeg is used by the original real-data runners only.

Next gate: a substantially larger explicitly consented and licensed corpus with multiple speakers, independent speaker/semantic-family splits, qualified phoneme alignment, new sealed evaluations, and eventual human intelligibility and naturalness and identity-distinction tests. No donor imitation, no claim a voice is natural or generally usable, no production promotion until independently qualified.
