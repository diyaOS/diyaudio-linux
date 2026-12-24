[SRP · Srpski](BIT-PERFECT.md)  |  **ENG · English**

# Bit-perfect playback without the audiophile mystique

Mikorist, diyaudio.rs Linux | 23 December 2026

I play a FLAC file. The DAC reads 44.1 kHz. I turn the volume down a little in the player. It still reads 44.1 kHz.

What have I established by looking at the display?

That it still says 44.1 kHz.

If the player turned the level down by multiplying the PCM samples by a gain factor, their values have changed. The DAC is reporting the sample rate perfectly accurately. All along I expected it to answer a question I hadn't asked.

[The Pavouk AD1865N-K build and research](DAC.en.md) · [Proposed experiment](https://linux.diyaudio.rs/en/dac/#protokol)

## What is bit-perfect playback?

Decoding a stereo FLAC gives me a series of numbers for the left and right channels. To claim bit-perfect playback up to the DAC input, I need to check that the same values arrived in the same order, in the right channels and at the same sample rate. I compare decoded PCM with received PCM. A sample can be packed into a wider word and keep the same value.

You can compare samples or use a dedicated bit test that the receiver recognises. RME describes one such procedure in the ADI-2 DAC manual [1]. The result applies to the path, format and settings tested.

**On a Dell OptiPlex 3050 Micro with an Amanero Combo384 we measured how the computer kept up with data delivery during playback. Confirming bit-perfect output at the receiver would require a separate sample integrity test.**

Want to use an equaliser, apply room correction or turn the volume down from your chair? Of course. I just want to know where in the chain that happened. By the time I turn down an analogue preamp, the digital samples have already gone through the DAC.

## How long is 5 µs?

Five microseconds is **0.005 milliseconds**, or 0.000005 seconds. There are 200,000 such intervals in one second.

Say you're sitting two metres from a speaker. Sound takes about 5.8 milliseconds to reach you. Move about **1.7 millimetres** closer and the direct sound arrives roughly five microseconds earlier. I'm using 343 m/s for air at 20 °C [16]. In the same time light travels almost a kilometre and a half in a vacuum [17].

Why five?

While music played on the Dell, with graphics, storage and network tests running in the background, we tracked the thread handling interrupts from the USB controller (xHCI). The kernel recorded when the thread became runnable and when it got CPU time. We measured the wait between those two events.

**In 6,234 of 6,286 matched wake-ups, the thread waited at most 5 µs.** The other 52 waits were longer. The longest was 23 µs. Sort the waits from shortest to longest and the value in position 6,224 is 5 µs. That's our P99, the 99th percentile. The median was 1 µs.

[Change the wait threshold and sample rate in the interactive chart](https://linux.diyaudio.rs/en/bit-perfect/#grafikon).

I could now write that my Linux system has five microseconds of latency. I'd be quoting a number straight from my own table and still be lying to you.

| What we are timing | Duration |
|---|---|
| xHCI thread wait under load, P99 | 5 µs |
| Time between consecutive samples in one channel at 44.1 kHz | 22.68 µs |
| Same interval at 48 kHz, the rate we used | 20.83 µs |
| Same interval at 192 kHz, for comparison only | 5.21 µs |
| One high-speed USB microframe [8] | 125 µs |
| ALSA period of 512 frames at 48 kHz | 10.67 ms |
| PipeWire block of 1,024 frames at 48 kHz | 21.33 ms |

Divide one second by the sample rate to get the interval between samples. At 48 kHz, five microseconds is roughly a quarter of that interval. At 192 kHz it's nearly the whole thing. Does that mean I'll lose a sample at 192 kHz?

The computer prepares entire blocks in advance. The USB controller still has work queued while the thread waits for CPU time. Those two numbers alone can't tell us how many samples were lost, the delay from player to speaker or how much the DAC clock fluctuates. The distance to the speaker is just a way to picture the timescale.

## How music reaches the DAC

```mermaid
flowchart TD
 A["Music file or stream"] --> B["Player outputs PCM samples"]
 B --> C["Direct ALSA hw: output"]
 B --> D["PipeWire mixes or converts as needed"]
 D --> E["ALSA driver"]
 C --> E
 E --> F["Buffers and USB audio requests (URBs)"]
 F --> G["USB xHCI host controller"]
 G --> H["Asynchronous USB receiver / DAC"]
 H --> I["Analogue output"]
 H -. "Rate feedback" .-> F
 J["Device conversion clock"] --> H
```

Both paths are available by design. Album Player (APlayer and renderer 2.18) can use a direct ALSA hardware output, bypassing the shared PipeWire mixer. PipeWire and WirePlumber handle device selection and multiple audio sources on the desktop. Conversion may occur as required. The ALSA plug layer can also change format, rate and channel count [2, 3]. A direct path alone can't tell you whether the player itself changed the samples.

The OS doesn't switch the DAC on and off for each individual sample. In an asynchronous USB audio device the sampling clock is independent of the USB start-of-frame clock [4]. The host submits blocks of data and adjusts delivery in response to feedback. Buffers and the device clock separate delivery from conversion.

If playback drops out the moment I start copying files, I'd first check the buffer, errors and time threads spent waiting for the CPU. If I suspect the player recalculated something, I'll check the samples. To make a claim about noise or distortion at the DAC output I have to move to the other side of the device with the right instrument. That's also where you examine the effect of conversion clock jitter on the analogue signal [13].

## Windows, macOS or Linux?

Windows, macOS and Linux can deliver the same samples. Windows offers WASAPI exclusive mode [5], macOS has Core Audio and Linux has direct ALSA device access. In practice I first want to know what the player, mixer and driver did. If the same DAC receives identical samples without dropouts under the same conversion conditions, how could I tell which sounds better from the name of the OS?

I've used Linux since 2003. Habit is a big part of the answer. And when something stalls I can open the driver source, trace kernel events and show someone else how I got my results. That's why I use Linux. The distribution also contains some closed-source applications.

As for listening, I like the way this computer works with my DAC. I could have told you that before taking any measurements.

## What we measured

On 23 December 2026 the Dell was running an installed R5.1 system with local fixes for the next revision. We measured the existing 7.3.9-5-liquorix-amd64 kernel without rebuilding it or changing audio settings during the tests. The reference PC was a Dell OptiPlex 3050 Micro, Intel Core i5-7500T (four cores), 16 GB RAM, Intel HD 630, NVMe and Amanero Combo384 (asynchronous USB audio).

Chrome played stereo PCM at 48 kHz through PipeWire and ALSA to the Amanero. Chrome used F32LE, ALSA used S32_LE. We recorded kernel events without capturing music content. This run didn't cover direct APlayer output, DSD or HDMI.

The active ALSA period was 512 frames (10.667 ms), buffer capacity 32,768 frames (682.667 ms) and PipeWire quantum 1,024 frames (21.333 ms). Across 120 readings in 60 seconds, ALSA reported a delay of 2,157 to 3,199 frames, about 44.94 to 66.65 ms. The median was 56.26 ms. All 120 readings showed RUNNING with the same trigger time. The observed PipeWire nodes reported no errors. Buffer capacity, reported ALSA delay and end-to-end latency from the application to the analogue output are three different quantities.

### How late did the test thread wake up?

A separate CLOCK_MONOTONIC probe running at a target interval of 1 ms measured the difference between scheduled and actual wake-up (30,000 samples per core, 120,000 per main run). These figures concern the test thread. The next table covers real USB requests. The P99 range spans the individual cores. Maxima and exceedance counts cover the whole run.

| Condition | P99 across cores (µs) | Max (µs) | Over 100 µs | Over 1 ms |
|---|---|---|---|---|
| Standard probe | 18.620 to 59.162 | 2014.707 | 524 | 36 |
| FIFO 10 | 8.838 to 27.496 | 186.626 | 3 | 0 |
| FIFO 10 with music | 9.253 to 19.707 | 142.253 | 3 | 0 |
| FIFO 10 under combined load | 13.239 to 18.672 | 212.555 | 60 | 0 |
| FIFO 10, same load, nice +10 on the load generator | 13.035 to 15.423 | 245.992 | 73 | 0 |
| Separate I/O test A, NVMe Kyber | 11.051 to 13.810 | 206.044 | 59 | 0 |

P99 under load looked better than the highest baseline P99, yet the number of rare delays over 100 µs rose from 3 to 60. Both figures matter. We saw no demonstrated benefit from nice +10. In separate I/O test A, read P99 was 151.512 µs with a 3,984.298 µs maximum. Write P99 was 94.678 µs with a 405.301 µs maximum. We didn't run an equivalent test B with another scheduler, so we can't rank them. The probe establishes no hard real-time upper bound. For the limitations of these tests see [6, 7].

In the first complete 45-second combined run, peak total CPU usage was 49.62%, peak single-core utilisation 54.08%, NVMe busy time 33.18% and peak GPU time outside RC6 71.12%. Render-engine use averaged 17.05%. NVMe reads totalled 9.475 GB and writes 32 MiB. TCP loopback carried about 220 Mbit/s each way. Peak temperature was 63 °C. All 45 ALSA readings showed RUNNING. ERR was zero before and after. The router answered 44 ordinary ICMP requests, maximum 0.363 ms, without physical link stress. In round two with nice +10 the figures were 50.75% peak CPU, 56.12% single core, 34.28% disk busy, 70.12% GPU awake, 65 °C and ERR zero. We stopped an earlier, heavier attempt after 8.01 seconds at 77.9% GPU awake and excluded it from the completed runs.

### Real USB requests during playback

A USB Request Block (URB) is the structure a driver uses to submit work to the USB subsystem. Isochronous audio transfers use a queue of prepared blocks. Once a block completes, the request is submitted again. The Linux USB documentation describes the mechanism [8].

For audio OUT to the Amanero and its feedback IN endpoint, we traced `xhci_urb_enqueue` and `xhci_urb_giveback`. For thread scheduling we used `sched_wakeup` and `sched_switch`. We measure resubmission time from the moment the USB subsystem returns a request to the driver until the driver submits it again. Packet timing on the wire and DAC clock jitter are outside this measurement. We inferred the pending request count from the sequence of events without reading a hardware register.

In a passive 29.024-second run the ALSA format stayed unchanged in 29 of 29 observations. Both PipeWire nodes were active in all 30 readings, ERR zero. The driver reported an instantaneous feedback rate of 48,000 Hz 21 times and 48,001 Hz eight times. These readings don't measure the physical oscillator. In a separate 20.023-second cumulative schedstat observation, mean wait per timeslice was 1.279 µs for xHCI, 1.161 µs for PipeWire, 1.276 µs for pipewire-pulse and 1.142 and 1.297 µs for two renderer threads. These are averages.

In the first 10.003-second run an undersized ring buffer on one core overwrote 16,589 events. We analysed only the 4.837296-second window retained across all cores. Audio had 1,815 submissions and 1,815 completions, feedback 1,210 of each. Resubmission p50/P99/max was 12/33/43 µs for audio and 5/25/58 µs for feedback. We observed five audio and four feedback objects with an estimated four to five and three to four pending respectively. The xHCI wait P99/max was 7/23 µs, PipeWire 17/41 µs. The low figures are no reason to omit the trace loss.

We repeated the measurement with 4 MiB per core. Both final recordings lasted 10.003 seconds with no overwritten or dropped events. Common analysis windows across CPUs were 9.997668 and 9.871891 seconds. We stopped the first heavier attempt when a core reached a sampled 76.77%, before starting the loaded trace. We then reduced the load and maintained it throughout the recording.

| Actual audio transport | No added load | Under load |
|---|---|---|
| Audio submissions / completions | 3749 / 3749 | 3702 / 3702 |
| Audio objects / estimated pending | 5 / 4 to 5 | 5 / 4 to 5 |
| Audio resubmission p50/p95/P99/P99.9/max (µs) | 12/20/34/47/59 | 9/16/30/38/55 |
| Feedback submissions / completions | 2500 / 2500 | 2468 / 2468 |
| Feedback objects / estimated pending | 4 / 3 to 4 | 4 / 3 to 4 |
| Feedback resubmission p50/p95/P99/P99.9/max (µs) | 6/9/15/31/33 | 5/10/21/29/33 |
| Mismatches between total requested and actual lengths, OUT/IN | 0/0 | 0/0 |
| xHCI matched wake-ups | 6361 | 6286 |
| xHCI wait p50/P99/P99.9/max (µs) | 2/6/16/35 | 1/5/21/23 |
| PipeWire matched wake-ups | 942 | 930 |
| PipeWire wait p50/P99/P99.9/max (µs) | 1/18/61/61 | 1/2/5/5 |
| PipeWire-Pulse matched wake-ups | 468 | 462 |
| PipeWire-Pulse wait p50/P99/max (µs) | 1/5/22 | 1/3/3 |
| Matched waits over 100 µs | 0 | 0 |
| PipeWire ERR on both active nodes (11/11 readings each) | 0 | 0 |
| Lost trace events | 0 | 0 |

[Compare the two latency distributions on the same scale](https://linux.diyaudio.rs/en/bit-perfect/#sta-smo-merili).

We measured the interval between a recorded wake-up and the thread being switched onto the CPU [9]. P99 is the observation at position 0.99 times the sample count, rounded up. With fewer than 1,000 samples, P99.9 says little about the tail of the distribution and approaches the maximum.

The combined load lasted 20.013 seconds. TCP loopback carried 300,220,416 bytes in each direction (about 120 Mbit/s). NVMe O_DIRECT reads totalled 2,123,694,080 bytes and writes 8,388,608 bytes. Intel HD 630 rendered 2,015 GLES2 frames in 19.962 seconds. Peak CPU use was 43.15% overall and 46.94% on a single core. Disk busy time reached 20.09%, GPU time outside RC6 peaked at 72.22% and render-engine utilisation averaged 14.53%. The physical network interface used only 0.18% of its nominal 1 Gbit/s. Peak temperature was 64 °C. All 20 USB ALSA stream readings showed Running. This was well short of an 80% load across the whole machine. Loopback exercises the host TCP stack while leaving the physical link largely idle.

### How our own table could mislead us

To make the result look good, I could show you the PipeWire thread's P99 wait dropping from 18 to 2 µs under load. To make it look bad, I could point out that USB feedback P99 went up from 15 to 21 µs. Both statements are true.

Within the trace window the second run actually had lower recorded CPU peaks. Overall CPU use peaked at 22.19% compared with 29.12% in the first run. Single-core peaks were 28.12% and 30.93% respectively. A desktop has a life of its own. Two short recordings aren't enough to conclude that load speeds up or slows down audio.

In the retained events, the estimated audio request queue never ran dry. Total request lengths matched. Every reading of the observed PipeWire nodes showed zero in the ERR column. Zero lost trace events tells us about recording quality. We don't have final statuses for individual isochronous packets. We didn't measure received sample content or the analogue output.

## What about other systems?

Two published ETRAN means differ by 59 µs. In our baseline run that same number was the maximum audio resubmission time. [Compare the setups and the results.](https://linux.diyaudio.rs/en/dac/#nis)

I'd like to know too. When I open a page reporting a latency figure, the first thing I look for is what started and stopped the clock.

| System or project | What I found in the public documentation | What else a comparison needs |
|---|---|---|
| AudioLinux | CPU latency test on a Ryzen 5800X and a DPC test display for Windows 11 [18]. | A CPU test average and the P99 wait of a specific USB thread describe different things. We'd need the same test on the same computer. |
| Snakeoil OS | Headless operation, a choice of players and a real-time kernel [19]. | That overview gives no distribution of USB request return-to-resubmission times during playback. |
| piCorePlayer and Volumio | Their documentation covers use cases, devices and playback options [14, 15]. | I'd want the same USB interface, PCM stream, buffer, workload and event definitions. Any hardware differences need to be disclosed. |
| Windows | Windows Performance Analyzer shows time spent ready to run. The USB driver has separate latency metrics [10, 20]. | We need to identify what handles the request and which interval boundaries correspond to our measurement. |
| macOS | System Trace in Instruments distinguishes a runnable thread from one already running [11, 12]. | We need the same type of work, a comparable path to the DAC and the same method for computing percentiles. |

In the sources I reviewed on 23 December 2026 I couldn't find another series matching the hardware, audio path, events and conditions of our A/B test. Somebody may well have done it. If you have such a result, [post it in the forum thread](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/). Along with the number, say what you measured, on which machine, for how long, how many times and what the computer was doing at the time.

I hold myself to the same standard. If I rename my kernel High-End tomorrow, what changes at the output of my DAC?

## Why we're keeping Liquorix

We compared the USB and sound directories in the 7.3.9 and v7.3.9-lqx5 source trees. Their contents matched. The differences of interest were mainly in scheduling and configuration. That comparison alone can't establish the provenance of every byte in the compiled kernel.

PDS groups some FIFO priorities in the same queue. We had good reason to check whether the threads were holding each other up. We couldn't reproduce a dropout attributable to that in these tests. Switching to PREEMPT_RT would also require retesting graphics and HDMI. If I hear a click when pausing DSD, I'll first try to reproduce it. The PCM test leaves that question open.

**We're keeping Liquorix 7.3.9-5 and the tested audio settings.** This concludes our investigation of a separate kernel. We have a starting point if a repeatable issue turns up.

We measured USB and PipeWire on 23 December 2026 using R5.1 with local fixes. After installing R5.4 on the same Dell, I listened to music under maximum load without interruption. The tables report the R5.1 measurements.

We check routine updates every two to three months. Next come specific bug fixes and reductions in ISO size where practical. We measure the finished image, keeping SquashFS XZ, 1 MiB blocks and dictionary and the x86 BCJ filter. We check both live and installed systems. After all, I still want to watch a movie on that same computer.

## Check the numbers yourself

[The CSV histograms](merenja-2026-12-23.csv) give the number of observations for each whole microsecond from 0 to 61. The trace resolution is 1 µs. Zero means the two timestamps fall in the same recorded microsecond. Column values are counts. A is the run with no added load and B is the loaded run.

For audio and feedback we paired the return of each USB request with its next submission on the same endpoint. For xhci, pipewire and pulse we paired the first recorded thread wake-up with its next switch onto the CPU. Each pair counts once. To check the example, add up the first six rows in column B_xhci, from 0 to 5 µs. You'll get 6,234. The whole column sums to 6,286. P99 is the first row where the running total reaches 99% of the total count.

This lets you check the percentiles and maxima in the final A/B table. The histograms omit event order, process and device identifiers and playback content. You can't reconstruct the USB request queue from them. The raw system traces remain local.

## Sources and further reading

[Forum usernames, posts and dates](https://linux.diyaudio.rs/en/dac/#forum) · [Original titles and authors](https://linux.diyaudio.rs/en/dac/#literatura)

[1] [RME ADI-2 DAC User's Guide, Bit Test (31.15)](https://rme-audio.de/downloads/adi2dac_e.pdf#page=65), a practical data integrity test.

[2] [ALSA library, PCM plugins](https://www.alsa-project.org/alsa-doc/alsa-lib/pcm_plugins.html), format, rate and channel conversion and direct paths.

[3] [PipeWire, pw-top](https://pipewire.pages.freedesktop.org/pipewire/page_man_pw-top_1.html), RATE, QUANT, FORMAT, ERR and XRUN.

[4] [USB-IF, Audio Device Class 2.0, section 3.11](https://www.usb.org/sites/default/files/Audio2_with_Errata_and_ECN_through_Apr_2_2025.pdf), audio endpoint synchronisation.

[5] [Microsoft, WASAPI: Device Formats](https://learn.microsoft.com/en-us/windows/win32/coreaudio/device-formats), shared and exclusive modes.

[6] Bristot de Oliveira, Casini, de Oliveira, Cucinotta (2020), [Demystifying the Real-Time Linux Scheduling Latency](https://doi.org/10.4230/LIPIcs.ECRTS.2020.9), ECRTS. An analysis of PREEMPT_RT. Its results cannot be directly compared with our audio stream.

[7] [OSADL, Long-term monitoring of apparent latency in PREEMPT_RT Linux real-time systems](https://www.osadl.org/Abstract-20-Long-term-monitoring-of-app.rtlws12-abstract20.0.html?no_cache=1), long-term measurement methodology.

[8] [Linux kernel, The Linux-USB Host Side API](https://docs.kernel.org/driver-api/usb/usb.html), URBs and isochronous transfers.

[9] [Linux kernel, ftrace](https://docs.kernel.org/trace/ftrace.html), measuring wake-up and scheduling latency.

[10] [Microsoft, URB_GET_ISOCH_PIPE_TRANSFER_PATH_DELAYS](https://learn.microsoft.com/en-us/windows-hardware/drivers/ddi/usb/ns-usb-_urb_get_isoch_pipe_transfer_path_delays), a different definition of delay.

[11] [Apple, Analyzing audio performance with Instruments](https://developer.apple.com/documentation/audiotoolbox/analyzing-audio-performance-with-instruments), audio engine analysis.

[12] [Apple, System Trace in Depth (WWDC16)](https://developer.apple.com/videos/play/wwdc2016/411/), runnable and running states.

[13] Ashihara et al. (2005), [Detection threshold for distortions due to jitter on digital audio](https://doi.org/10.1250/ast.26.50), Acoustical Science and Technology 26(1), 50-54. A controlled listening study of simulated jitter. It doesn't measure scheduler latency or set a universal audibility threshold.

[14] [piCorePlayer documentation](https://docs.picoreplayer.org/components/picoreplayer/), an example of a specialised system.

[15] [Volumio OS](https://volumio.com/get-started/), an example of a dedicated playback image.

[16] [Central Michigan University, speed of sound in different media](https://people.se.cmich.edu/petko1vg/updated_l37.pdf#page=14), air at 20 °C.

[17] [NIST, speed of light in a vacuum](https://physics.nist.gov/cuu/Constants/Value/c.html).

[18] [AudioLinux, CPU latency test](https://www.audio-linux.com/), tests on a Ryzen 5800X.

[19] [Snakeoil OS, What is Snakeoil?](https://community.snakeoil-os.net/t/what-is-snakeoil/77), system and feature overview.

[20] [Microsoft, Understand Critical Path and Wait Analysis](https://learn.microsoft.com/windows-hardware/test/wpt/optimizing-performance-and-responsiveness-exercise-3), CPU Usage (Precise) view.

I wrote about the origins of the project in [Why I built my own Linux for audio](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/). In [The Digititis Bug](https://mikorist.com/bolest-digititisa/) I looked at what we put between the recording and the speakers. [Audiophilia, Snake Oil and the Infrastructure of Sound](https://mikorist.com/audiofilija-zmijsko-ulje-i-infrastruktura-zvuka/) and [Patkometrija (The Art of Comparing Gear)](https://mikorist.com/patkometrija/) apply to these figures too. It's easy to fall in love with something you built yourself. I don't even need a soldering iron. Tuning the kernel will do it.

[Emergency Care for Audiophiles](https://mikorist.com/urgentni-centar-za-audiofile/) is for when the DAC is already in pieces on the workbench.

[diyaudio.rs Linux](https://linux.diyaudio.rs/en/) · [Measurements and interactive chart](https://linux.diyaudio.rs/en/bit-perfect/#pet-mikrosekundi) · [Forum thread](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/)
