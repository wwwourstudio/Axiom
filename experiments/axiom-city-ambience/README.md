Axiom City Ambience — original procedural nonmusic SFX prototype

Pure offline mono synthesis and stereo mixer. No audio device/playback, no autoplay, sampled recording, protected music, speech, external model, network or deployment. Distinct original synthetic engines (car, bus, truck, motorcycle), horns, tire pass, footstep, wind, abstract non-speech crowd texture. Numeric waveform tests establish finite and bounded output, not natural city realism or listening acceptance.

API: synthesize(type,{sampleRate,id,gain}) -> Float32Array; spatialGains({x,z},{x,z,yaw}) -> equal-power stereo direction and attenuation; mixCity({events,listener,sampleRate,seconds,enabled,mute,volume}) -> PCM left/right + receipt. Coordinate units m, x right, z forward, yaw degrees +X. Events have unique id,type,position,start (seconds), optional endPosition and gain. Static or linear movement. Max 12 scheduled events, 8s block, 8–48kHz. Enabled false by default, mute and volume zero exact silence. No audio context or playback. A later renderer may map immutable fictional traffic/pedestrian snapshots into these bounded events, and a human may opt into playback; captions remain independent. Do not use this to control real traffic or invoke actual actions.

Technique: seeded PRNG and simple filtered noise, bounded oscillator spectra, smoothed envelopes and exact zero endpoints. Equal-power stereo pan and monotonic attenuation 1/(1+(distance/8)^2), static or interpolated world position. Peak limiter applies one gain to a complete block (non-streaming prototype, not transparent mastering). Numeric tests do not demonstrate actual audio latency, auditory realism or GPU performance; no browser integration.

Test: node --test city-ambience.test.mjs. 17 independent tests.
