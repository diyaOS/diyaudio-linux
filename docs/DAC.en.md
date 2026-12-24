[SRP · Srpski](DAC.md)  |  **ENG · English**

# My Pavouk AD1865, from the first build to the last screw

Mikorist · 24 December 2026 · [Interactive edition](https://linux.diyaudio.rs/en/dac/)

When I plug in the USB cable, Linux says Amanero Combo384. You can keep staring at lsusb. The AD1865 will never show up.

## Five DACs at Nixie's

Nixie's preamp had two inputs. We had five DACs on the table. Play Patricia Barber on one, switch to the other. Bob Dylan again. By the time everyone's had a turn you can pretty much predict what the others are going to say. That's about as far as agreement went.

In August 2022 I brought a Miro board with PCM63P-Y chips. Đole brought a Pavouk with an AD1865, a 300 Ω resistor and a 6N6P valve. Skrstic brought a Miro AD1865 with a Sparkos output stage. Our host had a DDDAC based on the PCM1794 and another Pavouk AD1865, this one using the chip's voltage output. Three AD1865s. Three different machines.

[The next day NIXIE62 picked the PCM63 as his favourite](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7088099). [Skrstic's post 4747](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7092044) describes the listening session. Tidal, mconnectLite and Album Player, two inputs, one track after another. There were no measurements or scorecards. When I say I liked something, you know how I came to that opinion.

## What was left on the bench

[The Serbian thread](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=419291&do=findComment) started back in May 2022. One of the first suggestions was to put a JLSounds interface in front of the Pavouk. Start building my DAC from the parts list on page one and you've already bought the wrong USB board.

[On 28 January 2024 NIXIE showed what he'd built](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453539&do=findComment) from parts left over from experiments. [I told him I'd take it the next day](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453571&do=findComment). Over on the other forum [NIXIE62 described the build while watching the Australian Open out of the corner of his eye](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7582964). There are five pictures in post 7909. [Here's the follow-up](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7584118).

| Part | January 2024 build | What it does |
|---|---|---|
| USB | [Chinese Amanero-compatible board with SiTime oscillators](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7582964) | Receives USB audio and outputs I²S. Our Linux machine reports Combo384. The name alone cannot authenticate the board. |
| Pavouk | [Board with shift registers](https://www.next.gr/circuits/audio/ad1865-based-audio-dac-with-i2s-input-and-voltage-output-c48388) | Arranges the serial data into left and right channel words and times the latch signals. |
| Conversion | [Analog Devices AD1865N-K](https://www.analog.com/media/en/technical-documentation/obsolete-data-sheets/AD1865.pdf), stereo, 18 bits per channel | Uses the voltage outputs with the internal amplifiers. This non-oversampling (NOS) design has no digital oversampling stage on the board. |
| Output | [Four 1 µF MKC capacitors in parallel on each channel](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453545&do=findComment), 4 µF per channel | Coupling capacitors between the chip's voltage outputs and the RCA sockets. No extra external current-to-voltage board or valve stage. |
| Power | [Custom 10 VA Trafomatic transformer with electrostatic and magnetic shielding](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453539&do=findComment) | [NIXIE62 used a Quasimodo tester to choose the secondary snubbers](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7582964). In a box that small the transformer is next door to everything. |
| Case | Plastic, 160 × 160 × 65 mm, small OLED | Displays the sample rate. [We eventually established that it says Ready at power-up](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453584&do=findComment). |

[I listened to it on 4 February](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453726&do=findComment). [By the 6th it was playing at my place](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453847&do=findComment). [On the 11th I compared the AD1862, PCM63 and AD1865](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=454141&do=findComment). I particularly liked the little one with electronic music. [I explained my choice in September](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=461414&do=findComment). I liked this output arrangement and the way it worked with the Amanero. I could just as easily have called it a day with the PCM63. Fortunately nobody on the forum keeps count of how often we call it a day.

The table describes the plastic unit from January 2024. Nixie took it back later that year. I listen to a second unit in a metal enclosure today. Linux identifies the USB receiver. To see what comes after it, we had to take the lid off.

## How this Pavouk ended up on my desk

Look at the tape holding the display in place and the reel of solder on the bench. I like that picture better than any brochure.

[Nixie posted the first five photos on Hi-Files, #91, 28 January 2024](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/4/#comment-845743) and described the build on [diyAudio.rs, #6544](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453539&do=findComment). A 10 VA transformer, USB receiver, AD1865N-K converter board and display fit inside a 160 × 160 × 65 mm plastic case. On 7 February [I quoted all five photos in post #127 as Mikorist](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/6/#comment-846164) and confirmed that this was the unit I had bought.

[![Top view. Eight yellow capacitors on the right, USB input and RCA pair at the back.](pavouk/02-pavouk.jpg)](pavouk/02-pavouk.jpg)

1. [Top view. Eight yellow capacitors on the right, USB input and RCA pair at the back.](pavouk/02-pavouk.jpg)
2. [During assembly, with the transformer and display board at the front.](pavouk/01-sklapanje.jpg)
3. [Rear panel. USB, RCA outputs, power switch and mains inlet.](pavouk/03-panel.jpg)
4. [On the bench. The OLED reads PCM 384 kHz.](pavouk/04-oled.jpg)
5. [The DAC connected and running with the lid off.](pavouk/05-proba.jpg)
6. [On my WHAMMY headphone amplifier. The display reads PCM 44.1 kHz.](pavouk/06-whammy.jpg)

[My photo from 7 July 2024, Mikorist #277](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/12/#comment-855006), shows the DAC on top of my WHAMMY headphone amplifier. A four-centimetre interconnect links the two. The display reads 44.1 kHz. An earlier photo on Nixie’s bench shows 384 kHz. The Dell trace from December 2026 used 48 kHz. Those are three separate occasions.

Photos 1 to 5 © Nixie. Photo 6 © Mikorist. Published with permission. [Gallery and ZIP](https://linux.diyaudio.rs/en/dac/#moj-pavouk)

## The metal Pavouk I listen to today

In July the black plastic DAC was sitting on my WHAMMY. In September a silver one appeared in its place. Did we just swap the enclosure? [Nixie settled that question on 26 August 2024, Hi-Files #519](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/21/#comment-857534). He took the plastic unit back and built the metal one for me. Same basic design, larger display. He mentions [a Chinese enclosure, #524](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/21/#comment-857551).

[On 3 September, #526](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/22/#comment-858071), Nixie showed the finished unit. Leonardo machined the openings for the switch and display and made the acrylic window. [Two days later I posted my photo, #528](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/22/#comment-858168). In [my October photo, #584](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/24/#comment-861528), the DAC sits between a Fosi V3 and the WHAMMY.

[![Top view of the finished Pavouk](pavouk/20-metal.jpg)](pavouk/20-metal.jpg)

- [Before machining the front panel](pavouk/13-metal.jpg)
- [Inside the metal enclosure in August](pavouk/14-metal.jpg)
- [USB, RCA outputs and mains inlet](pavouk/15-metal.jpg)
- [Finished front panel, 3 September](pavouk/16-metal.jpg)
- [Looking in from the front](pavouk/17-metal.jpg)
- [Looking in from the back](pavouk/18-metal.jpg)
- [The output board seen from the side](pavouk/19-metal.jpg)
- [Top view of the finished Pavouk](pavouk/20-metal.jpg)
- [On my WHAMMY, 5 September](pavouk/21-metal.jpg)
- [Between a Fosi V3 and the WHAMMY, 31 October](pavouk/22-fosi.jpg)


Bench photos © Nixie. Photos on the WHAMMY © Mikorist. Published with permission.

We often look for older Nichicon and ELNA series on KupujemProdajem and buy parts from Mouser and HiFi Collective. The silk people mention is quite literal. In [ELNA’s SILMIC II datasheet](https://www.tech.juaneda.com/download/Elna_Silmic_II.pdf) it refers to the fibres in the separator paper. The photos do not identify the series of every capacitor in this build.

### Ringing in the power supply

I specifically asked Nixie to test the toroidal transformer. I can confirm the Schottky rectifier diodes and ELNA electrolytics. The 10 VA rating and Quasimodo test below are documented for the January build. The eight yellow capacitors in the photo belong to the analogue output, four per channel.

When the rectifier switches, leakage inductance and stray capacitance can produce a short burst of ringing. A scope will show its frequency and how quickly it dies away. Copying 100 Ω and 100 nF from another schematic tells me very little about this transformer. [NIXIE62, #7909, 29 January 2024](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7582964), describes using [Mark Johnson’s Quasimodo test jig](https://www.diyaudio.com/community/threads/simple-no-math-transformer-snubber-using-quasimodo-test-jig.243100/) to select the snubbers for these particular secondaries. The jig excites the winding so you can see the response as you adjust the damping.

The rectifier, filter, capacitor ESR, wiring, current return paths and grounding all matter in the finished supply. [NIXIE mentioned PSUD2 in the GM70 discussion, #120, 22 November 2023](https://www.diyaudio.rs/topic/10786-gm70/?comment=450305&do=findComment). That is an example of modelling a supply. For this DAC I have his account of the bench test, but no simulation file, final component values or before-and-after scope captures of the secondaries.

The shape of the core is only one part of a power supply. I want to know whether the hum comes from the box or the speakers. Then I want to see how the chassis is earthed where the design calls for it, where the shield is connected and where the charging currents return. The original enclosure was plastic. For that build Nixie describes both the earthed screen between the windings and the magnetic shield around the transformer.

An [EMI/RFI filter](https://www.mouser.com/pdfDocs/schaffner-engineers-guide-designing-emi-filters1-13-17.pdf) addresses conducted interference. A [DC blocker](https://sound-au.com/articles/xfmr-dc.htm) may help if an offset on the mains is driving the core towards saturation. Those are design options. I have no record of either being fitted here.

Cable resistance, contacts and routing can all be checked. Before blaming the last metre of cable I want to know what happens inside the box. A scope reading needs a stated test point and a reference. [Tektronix explains why the protective earth must stay connected](https://www.tek.com/en/documents/application-note/three-facets-floating-measurement-solutions).

## Linux says 32 bits. The chip takes 18.

Both are correct. In our run Chrome delivered F32LE and ALSA used S32_LE. One is floating point, the other signed integer. The [USB interface](https://www.amanero.com/site/combo384.html) supports its own formats. Downstream, the [AD1865](https://www.analog.com/media/en/technical-documentation/obsolete-data-sheets/AD1865.pdf) contains one 18-bit converter per channel. The interesting question is what survived the trip.

### How many distinct values reach the chip?

[Try 16, 18 and 24-bit words](https://linux.diyaudio.rs/en/dac/#word-lab)

Take two adjacent positive 24-bit values, 0x123450 and 0x123451. Keep the upper 18 bits and both give 0x048D1. Two distinct input words have become one value after dropping the lowest six bits. This is a numerical example with no rounding or dither. We haven't captured data or latch signals on the board.

A CD gives us 16 bits per channel. With correct alignment and zero padding all 16 fit in 18. To find out whether they survived the player, mixer and USB path, send a known sequence and compare it at the chosen point. Word size and the display cannot answer that. The interface can also advertise DSD. We describe only PCM on this board.

We tend to call it an R-2R DAC. The data sheet specifies a combination of a segmented decoder and an R-2R ladder. Our shorthand “straight to RCA” needs some unpacking too. Current-to-voltage conversion and amplification take place inside the chip, with coupling capacitors on the output.

## A scope trace and a little arithmetic

In [post 4750 of that same thread](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7092199), NIXIE62 put up scope traces for a Topping D10s and a Pavouk AD1865. The stated settings were a 20 kHz tone, 24 bits and 96 kHz over USB. [Post 6818](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7368936) has two more attachments using different tone frequencies and sample rates. Both posts predate my little DAC.

If 96 kHz actually reached the converter, a 20 kHz tone gets 4.8 samples per cycle on average. That's 24 samples in five cycles. A converter that holds each value until the next sample also produces an image at 96 − 20 = 76 kHz. The third harmonic of that tone is at 60 kHz. Count the image as a harmonic and the measurement falls apart.

That's a prediction from [Figure 14 of MT-013](https://www.analog.com/media/cn/training-seminars/tutorials/mt-013.pdf). To test it we'd need to know the instrument bandwidth and capture fast enough. A 96 kHz ADC only covers frequencies up to 48 kHz. Resolving 76 kHz requires wider bandwidth and suitable anti-alias filtering. Neither the shape of a trace nor a file name tells us the THD+N of this unit.

### Six scope captures. Check the scales first.

[NIXIE62, #4750, 9 August 2022](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7092199). The nominal signal was a 20 kHz sine at 24 bits and 96 kHz. Yellow shows the waveform, red the spectrum. Both time bases are 50 µs per division. One vertical division on the second FFT represents five times the voltage of a division on the first. Do not compare red peak heights by eye.

[![Topping D10s · 2.03 V RMS · FFT 100 mV/div](pavouk/07-topping.jpg)](pavouk/07-topping.jpg)

Topping D10s · 2.03 V RMS · FFT 100 mV/div

[![Pavouk AD1865 · 2.20 V RMS · FFT 500 mV/div](pavouk/08-ad1865.jpg)](pavouk/08-ad1865.jpg)

Pavouk AD1865 · 2.20 V RMS · FFT 500 mV/div

[NIXIE62, #6818, 5 June 2023](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7368936). The nominal tones and formats below come from the attachment names. The scope’s frequency counter gives its own estimate. Both the test tone and the time base change between captures.

[![Pavouk AD1865 · 10 kHz, 24/96 · 50 µs/div](pavouk/09-pavouk.jpg)](pavouk/09-pavouk.jpg)

Pavouk AD1865 · 10 kHz, 24/96 · 50 µs/div

[![PCM63 · 20 kHz, 24/192 · 20 µs/div](pavouk/10-pcm63.jpg)](pavouk/10-pcm63.jpg)

PCM63 · 20 kHz, 24/192 · 20 µs/div

[NIXIE62, #4757](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7092243) and [#4758](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7092250), 9 August 2022. The same DDDAC1794 with a coupling capacitor and then a transformer. The scope reads 1.15 and 2.10 V RMS. The voltage difference is about 5.23 dB, calculated as 20 log₁₀(2.10/1.15). That is a good reason to match levels before listening. The figures tell us nothing about playback volume at the listening session.

[![DDDAC1794 · capacitor output · 1.15 V RMS](pavouk/11-dddac.jpg)](pavouk/11-dddac.jpg)

DDDAC1794 · capacitor output · 1.15 V RMS

[![DDDAC1794 · Cinemag 600:600 Ω · 2.10 V RMS](pavouk/12-cinemag.jpg)](pavouk/12-cinemag.jpg)

DDDAC1794 · Cinemag 600:600 Ω · 2.10 V RMS

Scope captures © NIXIE62, used with permission. All six show audio outputs. None shows the secondary of the transformer in my unit.

On 24 December 2026 I called the build technically perfect in the Linux thread [Mikorist, #836](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=480530&do=findComment). That was my assessment. The Dell traces describe data delivery. I did not measure noise or distortion at the RCA outputs of this unit. The scope captures from 2022 and 2023 predate both of my 2024 units.

[NIXIE, #837, the same day](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=480531&do=findComment), describes how different boards and receivers sounded to him. He preferred the softer presentation he heard with the Amanero in some pairings. The 16-bit, 96 kHz limit he mentions is specific to the PCM56 board by Miro. This Pavouk uses an AD1865N-K.

I joined the discussion on diyAudio.com in [#4754](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7092236) and [#4756](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7092239), and again the following year in [#6819](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7368959). Hi-Files preserved the photographs. The thread on diyAudio.rs tells how the unit came to live here. Nixie and I can disagree about the sound and still take each other’s measurements seriously. To me that is high-end DIY. Some of us live a few streets apart, others half a world away.

### What I heard

In [post #6819 on diyAudio.com, 5 June 2023](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7368959), I reminded Nixie that three of us had listened to the output of my motherboard and a PCM63P and could not tell them apart on that occasion. I see no reason to leave that part out.

[On 7 September 2024, Hi-Files #542](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/22/#comment-858229), I was already describing the Pavouk playing through my Linux setup. [On 18 September, #552](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/23/#comment-858581), I explained my choice. I had lived with the PCM63 for two years, swapped at least ten op-amps and tried the AD1862. What stayed with me about the AD1865 was the bass and the sound straight from its voltage output.

I have listened to DACs costing anywhere from €400 to €5,000. This handmade one is in a class of its own for me. After all those measurements, how would I describe it? Analogue. Ask a hundred listeners and you have two hundred ears.

## The experiments in Niš

[Ana Đorđević, Marko Jelenković and Marko Ličanin, IEEESTEC 2010](https://www.elfak.ni.ac.rs/downloads/nnv/202021-01/ana-licanin-zahtev-istrazivac-pripravnik.pdf#page=177). They ran a 20-second sine sweep through an electrical loop and a room, using built-in audio and an external M-Audio ProFire 610. For each setup they took the earliest of 20 responses as the reference and measured the offsets of the remaining 19. The external interface produced smaller offsets in that setup. If all 20 arrive equally late the relative offset is zero even if the system has a considerable delay.

[Jelenković, Ćirić, Ličanin and Đorđević, ETRAN 2011](https://www.elfak.ni.ac.rs/downloads/nnv/202021-01/ana-licanin-zahtev-istrazivac-pripravnik.pdf#page=125). They aligned the responses in time and compared waveforms. Differences persisted after alignment. For our experiment we'd keep both the original capture and the aligned copy. Keep only the second and we've thrown away the timing evidence.

[Marko Ličanin, Dejan Ćirić, Darko Mihajlov and Momir Praščević, ETRAN 2021, AK1.4](https://www.etran.rs/2021/zbornik/Papers/004_AK_1.4.pdf#page=3). Researchers from the Faculty of Electronic Engineering and the Faculty of Occupational Safety at the University of Niš used a Raspberry Pi 4 to record room impulse responses. They took ten recordings for each of two signal paths with the desktop on and another ten per path with it off. These four means come from Figure 4 on pages 3 and 4.

| Measurement path | GUI on | GUI off | Difference of means |
|---|---|---|---|
| INMP441, MEMS over I²S | 25.473 ms | 13.383 ms | 12.090 ms |
| BeyerDynamic, Tascam US-1x2 over USB | 47.771 ms | 13.442 ms | 34.329 ms |

Read across each row first. The mean offset fell by 12.090 ms for the MEMS microphone and 34.329 ms for the Tascam path. We calculated the differences in the last column from the published means. Each set of ten recordings has its own zero, the earliest response in that set. In the Tascam setup the same interface handles playback and recording (Section II B, Figure 2). Subtracting the rounded means for these two signal paths cannot isolate the delay due to USB.

Now read down the GUI-off column. 13.442 ms − 13.383 ms = 0.059 ms = 59 µs. On the Dell running R5.1 only one of 3,749 USB audio resubmissions took that long. At least half took 12 µs or less and at least 99% took 34 µs or less. Under additional load the maximum was 55 µs across 3,702 resubmissions.

[![Niš and Dell. Two mean offsets differ by 59 µs on the Raspberry Pi. One USB resubmission took that long on the Dell.](https://linux.diyaudio.rs/media/59us-en.png)](https://linux.diyaudio.rs/en/dac/#dva-merenja)

[Interactive chart with the USB data and the Niš results](https://linux.diyaudio.rs/en/dac/#dva-merenja) · [PNG](https://linux.diyaudio.rs/media/59us-en.png) · [CSV](merenja-2026-12-23.csv)

In Niš, 59 µs separates two means. On the Dell it was the longest gap between the giveback and next enqueue tracepoints for the same request. To find out what came out of the DAC, we would have to measure its analogue outputs.

Switching off the desktop also changed how the researchers launched the script. They switched from the desktop to SSH. On the Dell I'd start both runs from the same SSH terminal and change only whether the desktop is running. I haven't done that test yet. It'll take more than somebody else's graph to make me remove Xfce.

## Belgrade, Novi Sad and other Serbian sources

The first four sources below are from the School of Electrical Engineering (ETF), University of Belgrade. When a paper mentions a DAC, look at the block diagram. In one experiment the converter is under test. In the next it simply drives a speaker so someone can measure a hall.

- [Dragana Šumarac Pavlović, Electroacoustics laboratory manual, ETF Belgrade, 2013](https://www.etf.bg.ac.rs/uploads/files/udzbenici/Praktikum_iz_elektroakustike.pdf#page=81). Figure V7.7 shows how the audio interface is wired when measuring loudspeaker impedance. Move the return connection and the measurement covers a different circuit.
- [Dušica Lukić, Measurement of the scattering coefficient, ETF Belgrade, INFOTEH 2010](https://infoteh.etf.ues.rs.ba/zbornik/2010/radovi/F/F-13.pdf). A maximum-length sequence excites a physical model of a room. The captured response includes the space the sound travelled through.
- [Jovana Protić, Miloš Bjelić and Miomir Mijić, ETF Belgrade, INFOTEH 2018](https://infoteh.etf.ues.rs.ba/zbornik/2018/radovi/RSS-1/RSS-1-2.pdf). Their software maps direct sound coverage in a venue. Microphone position affects the result. To compare two kernels I'd start with an electrical loop.
- [Đorđe Panin and colleagues, ETF Belgrade, INFOTEH 2019](https://infoteh.etf.ues.rs.ba/zbornik/2019/radovi/SUP/SUP-3.pdf). A robotic arm, shaker, microphone and AD/DA interface measure musical instruments. The useful lesson here is to make positions reproducible and automate the test sequence.
- [Milan Vuletić, University of Novi Sad, bachelor's thesis, 2018](https://www.rt-rk.uns.ac.rs/sites/default/files/%D0%B7%D0%B0%D0%B2%D1%80%D1%88%D0%BD%D0%B8-%D1%80%D0%B0%D0%B4-%D0%9C%D0%B8%D0%BB%D0%B0%D0%BD-%D0%92%D1%83%D0%BB%D0%B5%D1%82%D0%B8%D1%9B_0.pdf). The verification setup for a Cirrus Logic CDB46L60-A1 USB-C audio platform varies modes, formats and operating systems across Windows 7, Windows 10, Mac OS X and Linux. Figure 8 includes an APx analyser. This is the closest match here for a compatibility test matrix. It doesn't report our P99 distribution.
- [Bogdan Todorović, Novi Sad, 2026](https://zbornik.ftn.uns.ac.rs/index.php/zbornik/article/download/4447/4001/14838). An STM32 sound recorder with WAV storage, playback and an LM4871 amplifier. A compact example of how many stages remain even when we take the PC out of the picture.
- [Dejan Ćirić, Audio systems, University of Niš](https://cit2018.elfak.ni.ac.rs/files/2-course/IAA_02_Audio_sistemi_ppt.pdf) and [Digital sound processing, RAF](https://raf.edu.rs/citaliste/clanci/multimedija/digitalna-obrada-zvuka/). Teaching and introductory material on sampling, harmonic distortion and intermodulation.

## Croatia and Bosnia and Herzegovina

- [Hrvoje Domitrović, Kristian Jambrošić and Marko Horvat, Automatika 51(3), 2010, pp. 284 to 292](https://hrcak.srce.hr/61551). For reduced-bit-rate systems they use a complex test signal and a hearing model. That matters when assessing a codec. To test whether two PCM words match, compare their values.
- [Domitrović, Jambrošić and Antonio Petošić, Sound transmission, FER Zagreb, 2018](https://www.fer.unizg.hr/_download/repository/Prijenos_zvuka_SKRIPTA_W9Antzapred.pdf). Quantisation, transmission and quality relative to a reference. Start here if bits per sample and bits per second still sound like the same thing.
- [Ivan Kožar, FER Zagreb, master's thesis, 2024, section 5.4](https://repozitorij.fer.unizg.hr/theses/fer%3A12439/show-file/0). A bone-conduction headset uses a WM8994. Its 24-bit converters share the chip with DSP and mixing. Bit depth alone cannot tell you which processing was active.
- [ARTA Handbook, Heinrich Weber and Ivo Mateljan](https://www.artalabs.hr/AppNotes/ARTA%20Handbook%20Version%202.4%20English.pdf#page=34). Loop the measurement interface back on itself and check levels first. This gives the rig a baseline. Overload the input and what we've measured is the clipping of our own instrument.
- [Almir Bešić, Graphite piano, University of Sarajevo, 2016](https://people.etf.unsa.ba/~esokic/zavrsni/2016BESIC.pdf). Note selection, sample processing and the 8-bit PCF8591P. There are 256 possible output codes. A wider source file alone cannot add output levels.

## What we can compare fairly

Winning on paper is easy. Take our five microseconds, find somebody else's seven milliseconds and divide. Before doing the division I'd check where each of us started the clock.

| Source | What was measured | How to read it |
|---|---|---|
| [diyaudio.rs Linux, Dell, 48 kHz](https://linux.diyaudio.rs/en/bit-perfect/#grafikon) | Time from a matched xHCI thread wake-up until it ran. Loaded P99 was 5 µs, maximum 23 µs. | 6,234 of 6,286 events took at most 5 µs. The remaining 52 took longer. The loaded capture lasted 10.003 s. The analysis covers 9.871891 s. |
| [Same Dell, USB requests](merenja-2026-12-23.csv) | P99 audio resubmission went from 34 to 30 µs. Feedback resubmission went from 15 to 21 µs. | One got shorter, the other longer. One pair of runs doesn't show that extra load improves sound. |
| [Cucinotta, Faggioli and Bagnoli, LAC 2011, Table 1](https://retis.santannapisa.it/~tommaso/publications/LAC-2011.pdf) | JACK without clients, 128 frames at 96 kHz. Nominal period 1,333.33 µs. Reported maxima for CFS and FIFO were 1,555 and 1,423 µs. | The authors compare driver cycle intervals under different scheduling policies. Their clock includes the wait for the next period. |
| [Linux-Sound, Table 1](https://wiki.linuxaudio.org/wiki/jack_latency_results), [method](https://wiki.linuxaudio.org/wiki/jack_latency_tests) | Edirol UA-25, synchronous JACK, two periods of 64 frames at 48 kHz. Two entries give 7.88 and 7.87 ms. | The signal travelled out and back in. On our setup we'd need to connect the output to a characterised ADC and measure the return. |
| [Dunn and Dennis, AES 1994](https://www.nanophon.com/audio/diagnose.pdf) | How conversion timing errors affect the spectrum of a tone. Sinusoidal clock modulation can produce sidebands. | Testing our DAC requires a clock or analogue output measurement with a known input and checks for other causes of sidebands. |
| [Ashihara and colleagues, Acoustical Science and Technology, 2005](https://www.jstage.jst.go.jp/article/ast/26/1/26_1_50/_article) | A two-alternative forced-choice test with simulated random jitter on music found thresholds on the order of several hundred ns for trained listeners. | That threshold belongs to that experiment. Comparing it with USB thread scheduling time tells us nothing about audibility. |

[USB Audio 2.0](https://usb.org/sites/default/files/Audio2_with_Errata_and_ECN_through_Sep_14_2026.pdf#page=39) describes how an asynchronous sink signals the required delivery rate back to its source. Data arrives in packets while the converter runs on a clock. Our trace shows audio OUT and feedback IN. It can't tell us how far a clock edge moved inside the box.

[AudioLinux, Snakeoil OS, Windows and macOS](https://linux.diyaudio.rs/en/bit-perfect/#kako-se-poredimo-sa-drugim-sistemima) are covered separately. A trace from the same hardware with the same event boundaries, workload and calculations could sit beside ours. I found no such matched pair in the material reviewed.

## How I'd run the next test

This is a proposed experiment. So far we've recorded kernel events on the physical Dell. We don't yet have our own analogue measurements of this unit.

1. Controls. Keep the Dell, USB port, cable, DAC and level fixed. Use known local PCM. Run separate series at 44.1 and 48 kHz. Record the player, system version, output path, format, period size and count, gain, DSP and load. I will label the kernels K1 and K2 in a future test. In the published experiment, A and B refer to different workloads on the same kernel.

2. Repetition. Start with ten pairs of 60-second runs, one run per kernel (K1 and K2) in each pair, randomising the order within each pair. Run idle and loaded series separately, then repeat after reboot. Publish every pair, event counts, P50, P99, P99.9, maximum, xruns and trace losses. Flag and repeat invalid captures.

3. Bits. Send the same known sequence through direct ALSA and through PipeWire. Capture I²S after the USB interface and the words at the AD1865 inputs with their latch. Compare channels, alignment and each sample against the expected format. Use a separate sequence that changes only the lowest six bits of a 24-bit word. Report where identity ends.

4. Analogue output. Measure the test loop's noise and distortion first. Then run the same stimulus through the DAC with the same load and input range. Record level, response, noise, THD+N and spectrum with the measurement bandwidth stated. Show audio-band and wideband captures separately. For delay, use a synchronised reference and account for the ADC.

5. Listening. Match the output levels, hide which system is running, randomise A and B and fix the trial count and scoring rule in advance. Record identification and preference separately.

## Who said what on the forums

The number beside a username links to the post. The page link opens the surrounding discussion. The notes below summarise the originals. Usernames follow the spelling on each forum.

### Hi-Files · AD1865 DAC (blast from the past)

- [Nixie #91](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/4/#comment-845743) · 2024-01-28 · [page 4](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/4/). Five pictures of the first build.
- [Mikorist #127](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/6/#comment-846164) · 2024-02-07 · [page 6](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/6/). My post quoting Nixie’s five photos.
- [Mikorist #277](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/12/#comment-855006) · 2024-07-07 · [page 12](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/12/). The plastic unit on my WHAMMY.
- [Nixie #519](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/21/#comment-857534) · 2024-08-26 · [page 21](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/21/). Which unit went to whom.
- [Nixie #524](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/21/#comment-857551) · 2024-08-26 · [page 21](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/21/). Where the enclosure came from.
- [Nixie #526](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/22/#comment-858071) · 2024-09-03 · [page 22](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/22/). The finished metal unit and Leonardo’s front panel work.
- [Mikorist #528](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/22/#comment-858168) · 2024-09-05 · [page 22](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/22/). The new unit at my place.
- [Mikorist #542](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/22/#comment-858229) · 2024-09-07 · [page 22](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/22/). Listening on Linux.
- [Mikorist #552](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/23/#comment-858581) · 2024-09-18 · [page 23](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/23/). Why I liked the AD1865.
- [Mikorist #584](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/24/#comment-861528) · 2024-10-31 · [page 24](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/24/). Fosi V3, Pavouk and WHAMMY.

### diyAudio.rs · AD1865 / AD1862 / PCM63P NOS USB DAC (blast from the past)

- [NIXIE #1](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=419291&do=findComment) · 2022-05-24 · [thread](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/). Early JLSounds and Pavouk configuration.
- [NIXIE #6544](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453539&do=findComment) · 2024-01-28 · [p. 298](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/page/298/). Build, AD1865N-K, transformer, display and case dimensions.
- [NIXIE #6547](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453545&do=findComment) · 2024-01-28 · [p. 298](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/page/298/). Voltage output and four coupling capacitors per channel.
- [NIXIE #6548](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453546&do=findComment) · 2024-01-28 · [p. 298](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/page/298/). USB board variant and oscillators.
- [Mikorist #6549](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453571&do=findComment) · 2024-01-29 · [p. 298](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/page/298/). My reply once the box was ready to close. I’d take it.
- [NIXIE #6551](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453584&do=findComment) · 2024-01-30 · [p. 298](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/page/298/). Correction to the original account of the display. It says Ready.
- [Mikorist #6559](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453726&do=findComment) · 2024-02-04 · [p. 299](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/page/299/). My first posted impression of this particular build.
- [Mikorist #6580](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453847&do=findComment) · 2024-02-06 · [p. 300](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/page/300/). Listening to the plastic-cased unit at home.
- [Mikorist #6597](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=454141&do=findComment) · 2024-02-11 · [p. 300](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/page/300/). Listening to AD1862, PCM63 and AD1865. I described the last one as sweeter.
- [Mikorist #7062](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=461414&do=findComment) · 2024-09-18 · [p. 321](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/page/321/). Why I liked this combination of USB input and the chip’s voltage output.

### diyAudio.com · DAC AD1862: Almost THT, I2S input, NOS, R-2R

- [NIXIE62 #4675](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7088099) · 2022-08-04 · [p. 234](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/page-234). The five DACs, Mika’s PCM63P-Y and the host’s preference.
- [skrstic #4747](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7092044) · 2022-08-09 · [p. 238](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/page-238). Who brought each DAC, two Pavouk builds, the tracks and the listening procedure.
- [NIXIE62 #4750](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7092199) · 2022-08-09 · [p. 238](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/page-238). Topping D10s and Pavouk, 20 kHz signal at 96 kHz.
- [mikorist #5815](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7196037) · 2022-12-07 · [p. 291](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/page-291). Why I look at the interface and the analogue output stage. Personal opinion.
- [NIXIE62 #6818](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7368936) · 2023-06-05 · [p. 341](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/page-341). AD1865 and PCM63 captures with different test signals.
- [NIXIE62 #7909](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7582964) · 2024-01-29 · [p. 396](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/page-396). Five photographs, Pavouk, SiTime, shielding and Quasimodo.
- [mikorist #7923](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7584118) · 2024-01-30 · [p. 397](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/page-397). My English reply about a new home for the DAC.
- [mikorist #8001](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7591539) · 2024-02-06 · [p. 401](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/page-401). My comment on Linux and sound. An impression at the time, with no blind test reported.

### diyAudio.com · I2S to AD1865

- [Giordano #1](https://www.diyaudio.com/community/threads/i2s-to-ad1865.262991/post-4080571) · 2014-10-06 · [thread](https://www.diyaudio.com/community/threads/i2s-to-ad1865.262991/). I²S word-length question for the AD1865 on Raspberry Pi. A separate thread and a different device.

### diyAudio.rs · diyAudio.rs Linux OS

- [Mikorist #1](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=438135&do=findComment) · 2023-02-22 · [thread](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/). Start of the thread. The first post has since been edited.
- [Mikorist #2](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=438140&do=findComment) · 2023-02-22 · [thread](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/). Initial kernel choice and PipeWire.
- [Mikorist #3](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=438142&do=findComment) · 2023-02-22 · [thread](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/). The original software selection.
- [silentbob #199](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=439172&do=findComment) · 2023-03-05 · [p. 10](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/10/). Raspberry Pi 4, RT and rtirq. Listening impression.
- [Mikorist #216](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=439282&do=findComment) · 2023-03-06 · [p. 10](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/10/). XanMod and processor support.
- [asimze #219](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=439291&do=findComment) · 2023-03-07 · [p. 10](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/10/). Question about AMD K10.
- [Mikorist #220](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=439294&do=findComment) · 2023-03-07 · [p. 10](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/10/). Reply on Debian RT and Liquorix.
- [Mikorist #639](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=461069&do=findComment) · 2024-09-04 · [p. 30](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/30/). Fix tested on two machines and a VM.
- [ajeto #642](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=461076&do=findComment) · 2024-09-04 · [p. 30](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/30/). Same error after the fix.
- [mutayu #646](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=461083&do=findComment) · 2024-09-04 · [p. 30](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/30/). Retry on another USB stick.
- [Mikorist #647](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=461096&do=findComment) · 2024-09-05 · [p. 30](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/30/). UEFI for that particular image.
- [mutayu #652](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=461107&do=findComment) · 2024-09-05 · [p. 30](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/30/). Follow-up boot result.
- [Mikorist #718](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=469937&do=findComment) · 2025-09-11 · [p. 33](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/33/). Amanero, D10s and JLSound on Debian 12.
- [Mikorist #726](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=470010&do=findComment) · 2025-09-17 · [p. 33](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/33/). USB device identification.
- [Mikorist #727](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=470011&do=findComment) · 2025-09-17 · [p. 34](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/34/). ALSA and PipeWire with WirePlumber.
- [Mikorist #822](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=477589&do=findComment) · 2026-08-29 · [p. 38](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/38/). Amanero and direct ALSA output.

### diyAudio.rs · PC kao izvor zvuka - tema MK II

- [Mikorist #2409](https://www.diyaudio.rs/topic/1044-pc-kao-izvor-zvuka-tema-mk-ii/?comment=440287&do=findComment) · 2023-03-19 · [p. 110](https://www.diyaudio.rs/topic/1044-pc-kao-izvor-zvuka-tema-mk-ii/page/110/). XMOS and USB on Linux.

## Publications by original title

Original titles are retained, with Cyrillic titles transliterated for lookup. The links lead to the original documents. Institutions or sites are credited where an individual byline could not be verified.

- Ana Đorđević, Marko Jelenković, Marko Ličanin. [Ispitivanje latencije prilikom merenja impulsnog odziva prostorije kao akustičkog sistema](https://www.elfak.ni.ac.rs/downloads/nnv/202021-01/ana-licanin-zahtev-istrazivac-pripravnik.pdf#page=177). IEEESTEC, Niš, 2010, III and IV.
- Marko Jelenković, Dejan Ćirić, Marko Ličanin, Ana Đorđević. [Ponovljivost merenja impulsnog odziva prostorije](https://www.elfak.ni.ac.rs/downloads/nnv/202021-01/ana-licanin-zahtev-istrazivac-pripravnik.pdf#page=125). ETRAN, Banja Vrućica, 2011, Figs. 5 and 6.
- Marko Ličanin, Dejan Ćirić, Darko Mihajlov, Momir Praščević. [Analiza upotrebljivosti ekonomičnog audio hardvera prilikom snimanja impulsnih odziva prostorije](https://www.etran.rs/2021/zbornik/Papers/004_AK_1.4.pdf#page=3). ETRAN 2021, AK1.4, Fig. 4, pp. 3 and 4.
- Dragana Šumarac Pavlović. [Praktikum iz elektroakustike](https://www.etf.bg.ac.rs/uploads/files/udzbenici/Praktikum_iz_elektroakustike.pdf#page=81). ETF Beograd, 2013, V7.7, ISBN 978-86-7225-053-4.
- Dušica Lukić. [Merenje koeficijenta difuznosti refleksija](https://infoteh.etf.ues.rs.ba/zbornik/2010/radovi/F/F-13.pdf). INFOTEH Jahorina, 2010, F-13, 1051-1055.
- Jovana Protić, Miloš Bjelić, Miomir Mijić. [Softver za merenje pokrivanja direktnim zvukom u sistemima za ozvučavanje](https://infoteh.etf.ues.rs.ba/zbornik/2018/radovi/RSS-1/RSS-1-2.pdf). INFOTEH Jahorina, 2018, RSS-1-2.
- Đorđe Panin, Aleksandar Jocić, Nikola Knežević, Miloš Bjelić, Kosta Jovanović, Dragana Šumarac Pavlović. [Realizacija automatizovanog sistema za snimanje akustičkih karakteristika muzičkih instrumenata sa rezonatorskom kutijom pomoću robotske ruke](https://infoteh.etf.ues.rs.ba/zbornik/2019/radovi/SUP/SUP-3.pdf). INFOTEH Jahorina, 2019, SUP-3, Fig. 2.
- Milan Vuletić. [Realizacija upravljačke korisničke sprege za kontrolu softvera za snimanje i uređivanje zvuka](https://www.rt-rk.uns.ac.rs/sites/default/files/%D0%B7%D0%B0%D0%B2%D1%80%D1%88%D0%BD%D0%B8-%D1%80%D0%B0%D0%B4-%D0%9C%D0%B8%D0%BB%D0%B0%D0%BD-%D0%92%D1%83%D0%BB%D0%B5%D1%82%D0%B8%D1%9B_0.pdf). FTN Novi Sad, 2018, Fig. 8.
- Bogdan Todorović. [Uređaj za snimanje zvuka sa STM32 mikrokontrolerom](https://zbornik.ftn.uns.ac.rs/index.php/zbornik/article/download/4447/4001/14838). Zbornik radova FTN Novi Sad, 2026, §3.5, DOI 10.24867/36BE15Todorovic.
- Dejan Ćirić. [Inteligentni audio algoritmi, 2. Audio sistemi](https://cit2018.elfak.ni.ac.rs/files/2-course/IAA_02_Audio_sistemi_ppt.pdf). Elektronski fakultet u Nišu.
- Računarski fakultet. [Digitalna obrada zvuka](https://raf.edu.rs/citaliste/clanci/multimedija/digitalna-obrada-zvuka/). RAF, Čitalište, Multimedija.
- Hrvoje Domitrović, Kristian Jambrošić, Marko Horvat. [Ocjena nelinearnih digitalnih audio sustava pomoću smanjenja transparentnosti uporabom složenog ispitnog signala](https://hrcak.srce.hr/61551). Automatika 51(3), 2010, 284-292, Hrčak ID 61551.
- Hrvoje Domitrović, Kristian Jambrošić, Antonio Petošić. [Prijenos zvuka](https://www.fer.unizg.hr/_download/repository/Prijenos_zvuka_SKRIPTA_W9Antzapred.pdf). FER Zagreb, 2018.
- Ivan Kožar. [Projektiranje naglavnog uređaja za reprodukciju zvuka tehnologijom koštane provodljivosti s aktivnim propuštanjem glasa](https://repozitorij.fer.unizg.hr/theses/fer%3A12439/show-file/0). FER Zagreb, 2024, §5.4.
- Almir Bešić. [Grafitni klavir](https://people.etf.unsa.ba/~esokic/zavrsni/2016BESIC.pdf). ETF Sarajevo, 2016, §5.
- Heinrich Weber, Ivo Mateljan. [ARTA Handbook](https://www.artalabs.hr/AppNotes/ARTA%20Handbook%20Version%202.4%20English.pdf#page=34). ARTA Labs, English translation by Christopher J. Dunn.
- Tommaso Cucinotta, Dario Faggioli, Giacomo Bagnoli. [Low-Latency Audio on Linux by Means of Real-Time Scheduling](https://retis.santannapisa.it/~tommaso/publications/LAC-2011.pdf). Linux Audio Conference, 2011, Table 1.
- Julian Dunn, Ian Dennis. [The Diagnosis and Solution of Jitter-Related Problems in Digital Audio Systems](https://www.nanophon.com/audio/diagnose.pdf). AES, 96th Convention, 1994.
- Kaoru Ashihara, Shogo Kiryu, Nobuo Koizumi, Akira Nishimura, Juro Ohga, Masaki Sawaguchi, Shokichiro Yoshikawa. [Detection threshold for distortions due to jitter on digital audio](https://www.jstage.jst.go.jp/article/ast/26/1/26_1_50/_article). Acoustical Science and Technology 26(1), 2005, 50-54, DOI 10.1250/ast.26.50.
- Linux-Sound. [JACK Latency tests](https://wiki.linuxaudio.org/wiki/jack_latency_tests). jack_delay, Fons Adriaensen.
- Linux-Sound. [Latency Measurement Results](https://wiki.linuxaudio.org/wiki/jack_latency_results). Table 1, USB 2 and USB 3.
- Analog Devices. [AD1865, Complete Dual 18-Bit Audio DAC](https://www.analog.com/media/en/technical-documentation/obsolete-data-sheets/AD1865.pdf). AD1865 Rev. 0.
- Amanero Technologies. [Combo384](https://www.amanero.com/site/combo384.html). USB, PCM, I²S, DSD.
- USB-IF. [Universal Serial Bus Device Class Definition for Audio Devices, Release 2.0](https://usb.org/sites/default/files/Audio2_with_Errata_and_ECN_through_Sep_14_2026.pdf#page=39). AudioStreaming, feedback endpoint.
- Next Electronics. [AD1865 based audio DAC with I2S input and voltage output](https://www.next.gr/circuits/audio/ad1865-based-audio-dac-with-i2s-input-and-voltage-output-c48388). Next.gr, C48388.
- Analog Devices. [MT-013, Evaluating High Speed DAC Performance](https://www.analog.com/media/cn/training-seminars/tutorials/mt-013.pdf). Fig. 14.
- mikorist. [Audiofilija, zmijsko ulje i infrastruktura zvuka](https://mikorist.com/audiofilija-zmijsko-ulje-i-infrastruktura-zvuka/). mikorist.com, 2026-05-14.
- mikorist. [Bolest digititisa](https://mikorist.com/bolest-digititisa/). mikorist.com, 2026-05-30.
- mikorist. [Zašto sam napravio svoj Linux za audio](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/). mikorist.com, 2026-09-05.

## Sources and scope

Sources updated on 24 December 2026. The search started in Serbian, in both Latin and Cyrillic scripts, across ETF Belgrade, FTN Novi Sad, the Faculty of Electronic Engineering in Niš, ETRAN, IEEESTEC and INFOTEH. It then covered FER Zagreb, Hrčak, ETF Sarajevo and international sources for unresolved questions. Terms included D/A conversion, USB audio, I²S, latency, repeatability, impulse response and jitter. Priority went to work describing the setup and outcome. Teaching material, data sheets and forum posts are linked beside the claims they support.

This is a selection of publicly verifiable sources. The conclusions apply to the setups described. Some forum attachments require a login. The Pavouk logic is described from the available circuit account and the [I²S discussion](https://www.diyaudio.com/community/threads/i2s-to-ad1865.262991/post-4080571). The original schematic page was unavailable for checking the board revision. Source titles are translated for convenience. The links open the originals.

[The digititis bug](https://mikorist.com/bolest-digititisa/) · [Why I built my own Linux for audio](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/) · [Audiophilia, snake oil and the infrastructure of sound](https://mikorist.com/audiofilija-zmijsko-ulje-i-infrastruktura-zvuka/) (blog posts in Serbian) · [My comment on diyAudio.com](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7591539) · [Full Dell measurements](BIT-PERFECT.en.md)
