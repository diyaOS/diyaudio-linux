[SRP · Srpski](BIT-PERFECT.md)  |  **ENG · English**

# Bit-perfect playback without the audiophile mystique

Mikorist, diyaudio.rs Linux | Measured on 23 December 2026 · Comparisons updated on 24 December 2026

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

[APlayer, your USB DAC and albums](APLAYER.en.md) · [Phone remote](APLAYER.en.md#phone-remote) · [mconnect](APLAYER.en.md#mconnect)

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

The probe reads `CLOCK_MONOTONIC` on return from sleep and subtracts the scheduled wake-up time. Deadlines are 1 ms apart. If the next deadline has already passed, the probe schedules a new one 1 ms ahead. Each row covers 120,000 wake-ups on four cores. The first two rows each combine three runs of 10,000 wake-ups per core. Each remaining row covers one run of 30,000 per core.

The probe in `wakeup.c` sorts the delays and uses zero-based index `floor(0.99 × n)` for P99. For 10,000 wake-ups this selects the 9,901st value. The table shows the range of P99 values across those runs and cores, the overall maximum and the sum of the exceedance counts. The summaries cannot yield a pooled P99 for all 120,000 wake-ups.

| Condition | P99 range (µs) | Max (µs) | Over 100 µs | Over 1 ms |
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

For both endpoints I paired each `xhci_urb_giveback` with the next `xhci_urb_enqueue` for the same URB on that endpoint. The interval includes work in the USB stack. Neither tracepoint timestamps a packet on the wire. For thread wait times I paired `sched_wakeup` with the next `sched_switch` to that thread. The trace clock was `mono`. I inferred the number of outstanding requests from the event sequence without reading the hardware queue.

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

For USB and scheduling events [9] I used the nearest-rank method. For P99, multiply the number of pairs by 0.99, round up and count from one. With fewer than 1,000 pairs, the same rule at 0.999 always selects the maximum. That explains the identical PipeWire P99.9 and maximum. Two switches to the PipeWire thread in A and one in B had no matching wake-up and were excluded.

The combined load lasted 20.013 seconds. TCP loopback carried 300,220,416 bytes in each direction (about 120 Mbit/s). NVMe O_DIRECT reads totalled 2,123,694,080 bytes and writes 8,388,608 bytes. Intel HD 630 rendered 2,015 GLES2 frames in 19.962 seconds. Peak CPU use was 43.15% overall and 46.94% on a single core. Disk busy time reached 20.09%, GPU time outside RC6 peaked at 72.22% and render-engine utilisation averaged 14.53%. The physical network interface used only 0.18% of its nominal 1 Gbit/s. Peak temperature was 64 °C. All 20 USB ALSA stream readings showed Running. This was well short of an 80% load across the whole machine. Loopback exercises the host TCP stack while leaving the physical link largely idle.

### How our own table could mislead us

To make the result look good, I could show you the PipeWire thread's P99 wait dropping from 18 to 2 µs under load. To make it look bad, I could point out that USB feedback P99 went up from 15 to 21 µs. Both statements are true.

Within the trace window the second run actually had lower recorded CPU peaks. Overall CPU use peaked at 22.19% compared with 29.12% in the first run. Single-core peaks were 28.12% and 30.93% respectively. A desktop has a life of its own. Two short recordings aren't enough to conclude that load speeds up or slows down audio.

In the retained events, the estimated audio request queue never ran dry. Total request lengths matched. Every reading of the observed PipeWire nodes showed zero in the ERR column. Zero lost trace events tells us about recording quality. We don't have final statuses for individual isochronous packets. We didn't measure received sample content or the analogue output.

### Where did 47 requests go?

I counted 3,749 audio request resubmissions during ordinary playback and 3,702 with extra work running. The first thing I checked was when I started the clock.

Both recordings lasted 10.003 s. I counted from the first point at which all four cores had appeared in the trace through the last recorded event. In the second recording one core first appeared about 128 ms after the first core. The analysis windows differ by 125.777 ms, enough for about 47 resubmissions at 375 per second.

Take just the first nine seconds of each window and the counts match at **3,375 each**. P99 is then 33 and 30 µs, compared with 34 and 30 µs over the full windows. This is a check on the choice of window using the same two recordings.

[Change the time window on the chart](https://linux.diyaudio.rs/en/bit-perfect/#isti-interval)

Over the full windows, 65 of 3,749 resubmissions in A (1.73%) and 30 of 3,702 in B (0.81%) took more than 30 µs. I picked 30 µs because it was the P99 in B. It has no special significance as a dropout threshold. For the xHCI thread, even the direction of the change depends on the percentile. P99 fell from 6 to 5 µs while the seventh-longest wait, P99.9 in both runs, rose from 16 to 21 µs.

How much time was left before an underrun? Stereo S32_LE uses eight bytes per frame. The requests carried 1,008, 1,016 or 1,056 bytes, corresponding to 126, 127 or 132 frames. At 48 kHz that averages about 2.67 ms of audio per request. Some work is already in progress. Multiplying by the number of requests cannot tell us how much unplayed audio is left at each stage at a given instant.

Did the CPU spend less time in deep idle states in the second run? Possibly. I did not capture actual frequency or idle-state residency alongside the events. The [CPU frequency policy](https://docs.kernel.org/admin-guide/pm/cpufreq.html) alone cannot answer that question. I would repeat the runs in pairs, randomise the order within each pair and record [hardware residency counters](https://docs.kernel.org/admin-guide/pm/cpuidle.html). I left the system settings unchanged.

In the [per-second CSV](windows-2026-12-23.csv), each interval belongs to the second in which it ended. The last second is partial. Count its duration once, even though it appears on every row for that second. Omitted bins have zero counts. The [verification script](check_windows.py) uses only the Python 3 standard library. Both datasets are aggregates. They cannot reconstruct individual packets.

`python3 docs/check_windows.py`

## What about other systems?

If foobar2000 on Windows can deliver the same samples as Linux, why have I spent all this time tinkering? I want to know what happens when I start unpacking a few gigabytes halfway through a record. So I looked at where each person measured. One timed a thread waiting for the CPU. Another read the samples at the digital input. A third recorded the DAC's analogue output.

### How I got a 17% improvement by picking one row

I set a test thread on the Dell to wake up every millisecond. A millisecond (ms) is 1,000 microseconds (µs). If a thread due to wake at 10,000 µs wakes at 10,023 µs, it is 23 µs late. Each main run recorded 30,000 wake-ups per core, 120,000 in all.

At normal priority the thread was more than a millisecond late 36 times. With FIFO priority 10 it never crossed that threshold in these runs. **Those 36 delays belong to the test program.** We would have to check separately for interruptions in the music.

Then I lowered the priority of the programs generating the load. I left the player alone. Sort the delays from shortest to longest. P99 is the value at or below which at least 99% of the observations fall. I calculated it for each core and took the highest of the four. The maximum and the count of long waits cover all four cores.

| Same workload type, FIFO 10 | First run | Load at nice +10 |
|---|---:|---:|
| Highest per-core P99 | 18.672 µs | 15.423 µs |
| Longest wait | 212.555 µs | 245.992 µs |
| Waits over 100 µs | 60 | 73 |

Publish the first row alone and I have a 17% improvement. I could put an AUDIOPHILE EXTREME MODE button on the desktop. I still have to explain the other two rows. On the strength of these two runs, I wouldn't call the change a success.

### Fidelizer, foobar2000 and JPLAY on Windows

[Fidelizer](https://fidelizer-audio.com/user-guide/) can change priorities, stop selected services and request a system timer resolution of 0.5 ms. That number describes a timer setting. [AudiophileOptimizer](https://www.highend-audiopc.com/PDF/audiophile-optimizer-setup-guide.pdf#page=13) also offers CPU, power and interrupt settings. To see what happened to the audio, we need to look at the output.

[In 2015 Archimago recorded the analogue output of a TEAC UD-501](https://archimago.blogspot.com/2015/08/measurements-audiophile-sound-and.html) through an E-MU 0404 USB. On Windows 10 he ran Fidelizer 6.8 Demo in Extremist mode and adjusted foobar2000 too, including WASAPI event mode and a 50 ms buffer. The process count fell from **59 to 51** and the thread count from **893 to 705**. At 24 bits and 96 kHz he found no significant change in frequency response, noise or intermodulation distortion plus noise. The J-Test spectra were practically identical too.

He also used about 30 seconds of music. Align two recordings of the analogue output and subtract one from the other. The less signal left, the greater the null depth in decibels (dB). He measured about **80 dB** with lossless sources and about **65 dB** with a 320 kb/s MP3 control. The method picked up the change of source. That 15 dB difference tells us nothing about how loud either player was.

In the same report, JPLAY 6.2 Trial at 24 bits and 48 kHz performed worse with ULTRAstream and Kernel Streaming than with Classic and ASIO. For files of this kind played through foobar2000, the [JPLAY manual](https://jplay.eu/manual/) specifies **Force 24** under Bitstream. The article does not show a repeat with that setting. I'd limit the finding to the combination tested at the time.

### What came out of foobar2000 and what came out of the DAC?

[BitPerfect for Mac](https://bitperfectsound.blogspot.com/p/what-is-bitperfect.html) is a player that takes over playback while you choose music in iTunes. When I describe a signal path as bit-perfect, I'm claiming that the receiver got the original sample values. How would I check that?

[In 2022 Jack Whitham connected an oscilloscope to a computer's S/PDIF output](https://www.jwhitham.org/2022/05/spdif.html). He captured part of a known pattern from a test WAV, decoded it and compared it with the original. It matched with foobar2000 and its WASAPI plug-in on Windows, and with aplay and mplayer on Linux. It didn't match with the version of Audacity he tried, even though that used WASAPI too. That's why I want more than a driver name.

[In 2017 Archimago connected three computers to the same TEAC UD-501 USB DAC](https://archimago.blogspot.com/2017/01/measurements-raspberry-pi-3-as-usb.html). This time the measurement point was the analogue output.

He measured the Surface and ODROID almost five months before the Raspberry Pi.

| Computer | System and player |
|---|---|
| Microsoft Surface Pro 3 | Windows, foobar2000 |
| Raspberry Pi 3 | Linux, piCorePlayer [14] |
| ODROID-C2 | Linux, Volumio [15] |

At 16 bits and 44.1 kHz, 24 bits and 96 kHz, and 24 bits and 192 kHz he found no significant differences in that setup. Our Dell and Amanero were outside the scope of that comparison.

### Snakeoil OS, AudioLinux and a mix-up over microseconds

A [Snakeoil OS forum post](https://community.snakeoil-os.net/t/huge-latency-snakeoil-iso-1-0-0/770) reports an average near 2,000 ns, which is 2 µs. The poster says TinyMPD showed no more than 10 µs without identifying the statistic. We cannot compare the two as averages.

In 2022 [forum member snoopy8](https://community.snakeoil-os.net/t/latency-from-cyclic-test-in-nuc/1044/13) ran cyclictest on an Intel NUC 8i5BEH while MPD was playing music. He used a custom 5.10.41-rt42 kernel, BIOS tweaks, CPUset and priority 90. For the standard Snakeoil OS features see [19]. I've converted the nanoseconds in his output to microseconds and kept the original thread numbers.

| Thread | Period | Mean | Maximum |
|---|---:|---:|---:|
| 0 | 10 ms | 2.258 µs | 5.748 µs |
| 1 | 10.5 ms | 2.343 µs | 5.747 µs |
| 2 | 11 ms | 2.426 µs | 6.335 µs |
| 3 | 11.5 ms | 2.774 µs | 5.383 µs |

On our Dell the test thread woke up at most 142.253 µs late during music playback, with a 1 ms period and FIFO priority 10. The **5 µs** on our chart is the P99 wait of the actual USB thread. Putting 5 next to 6.335 would compare one thread's percentile with another thread's maximum on different machines doing different jobs.

The [AudioLinux screenshot](https://www.audio-linux.com/images/latency_linux.jpg) [18] shows cyclictest on a Ryzen 5800X at priority 98 with a 100 µs period and 600,000 iterations per visible thread. The maxima range from 3 to 7 µs. The 0 µs beside `/dev/cpu_dma_latency` is a [PM QoS request](https://docs.kernel.org/admin-guide/pm/cpuidle.html#power-management-quality-of-service-for-cpus) that constrains CPU idle-state selection. The [Windows 11 screenshot](https://www.audio-linux.com/images/latency.jpg) shows 2,151 µs in the Absolute Maximum field. [Klippel documents](https://www.klippel.de/dm/?page=details&pid=3639) limited functionality of DPC Latency Checker from Windows 10 onwards. I exclude that figure from comparisons.

In the 2021 ETRAN paper, the rounded mean offsets for the two signal paths with the desktop off differ by 59 µs. On the Dell, just one of the 3,749 USB resubmissions in the baseline run reached that maximum. Try changing the Raspberry Pi desktop setting and the Dell workload in the chart.

[Niš studies](https://linux.diyaudio.rs/en/dac/#nis) · [ETF Belgrade and FTN Novi Sad](https://linux.diyaudio.rs/en/dac/#srbija) · [Interactive 59 µs chart](https://linux.diyaudio.rs/en/dac/#dva-merenja)

### What I would repeat on the same machine

I'd keep the Dell, USB port, Amanero, PCM recording, sample rate, buffer and background work the same. I'd run each test several times for equal periods. In Windows Performance Analyzer [10, 20] and Instruments System Trace on macOS [11, 12], I'd look for the moment the corresponding thread became ready and the moment it got the CPU. I'd check separately whether I could match the same USB request return and resubmission events.

To check sample integrity I'd need to read the PCM at the receiver. For an analogue comparison I'd record the same DAC at the same level. If you have a comparable measurement, [post it in the forum thread](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/). Please include the workload, duration and the two events that started and stopped the clock.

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
