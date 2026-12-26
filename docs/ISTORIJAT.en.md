[SRP · Srpski](ISTORIJAT.md) | **ENG · English**

# From Linux.txt to R5.6

If you’re here to install Linux, [start with the USB guide](USB.en.md). This is the story behind that guide.

## Before I built my own Linux

Around 2002 I helped put together a small Windows system that booted from CD. I’ve used Linux since 2003. Years later I was listing Slax, MoviX and Puppy on an audio forum. In October 2013 I described starting with a minimal Ubuntu installation, adding the tools you needed and saving it with Remastersys. The bit that took forever was remembering everything I’d changed the last time.[^1]

I also used Logic Pro on a Mac to make music. When NIXIE wanted Linux on a USB stick for listening, the record had already been made. You wanted to plug the stick in, find the album and choose an output. By the time we started a separate thread, I’d already spent at least two hundred hours on my own setup.[^2]

## Why a 2023 post offers R5.6

[On the website](https://linux.diyaudio.rs/en/history/#odluka)

In January 2023 I wrote that everything was scattered across the forum. In February I opened a thread and put the download in the first post. I still edit that post when a release comes out. Anyone looking for an ISO today would have to read more than 800 replies to find the latest link otherwise.

That leaves a small trap for anyone tracing the history. The date on the first post makes it look as if we had R5.6 in 2023. Open the third post for the early package list and the 26 February post for my Linux.txt build notes. To identify today’s image, use the release name, the file size and its SHA256 checksum.[^3]

## I closed the player. Why is it back?

[On the website](https://linux.diyaudio.rs/en/system/#daemon)

I stopped APlayer from my phone. Three seconds later it was back. In a minimal setup I put together in March 2023, I had arranged for it to do exactly that. If someone had tidied up all the “unnecessary” processes, I’d have had to sit down and put things back.

In Unix, a daemon is a process that runs in the background. The name predates Unix. Fernando Corbató explained how his group at MIT’s Project MAC borrowed the idea from Maxwell’s demon. The one in physics keeps sorting molecules. On a computer a process waits in the background for work.

So what brought the player back? That depends on what supervises it and what happens when it exits. On R5.6, run `systemctl show aplayer.service -p ActiveState -p Restart -p RestartUSec`. ActiveState gives the service’s current state. Restart tells you when systemd will start it again and RestartUSec gives the delay it uses. The three seconds come from the old post. Check the settings on your machine today.

I also tried running without a graphical desktop, using just my phone. On that machine I couldn’t hear a difference. I did notice something else. Services took about 25 milliseconds to start, while UPnP spent another 15 to 20 seconds discovering devices around the house. It matters when you stop the clock.[^4]

## A biscuit tin and a half-kilo power brick

[On the website](https://linux.diyaudio.rs/en/hardware/#adapter)

The 45 W adapter got hot, the PC would sometimes shut down and I heard interference. NIXIE suggested a larger Dell adapter. With 240 W plugged in, the CPU was still stuck at 800 MHz. After moving to Libreboot I saw up to 3.2 GHz. My 2025 post mentions an i7. The more recent measurements list an i5-7500T. Leave the factory firmware in place to try the live USB.[^5]

My OptiPlex takes up about as much desk space as a small biscuit tin. It’s quiet, quick and worth every penny. When I sat down to sort it out, I spent most of my time on the thing under the desk.

The label gives the adapter’s rated output. What power rating did the Dell manage to read when I plugged it in? Dell lists a 65 W external adapter for the OptiPlex 3050 Micro with a 35 W processor. The 240 W entry in that table belongs to the Tower. I bought my 240 W adapter separately.

There’s even a PCB on GitHub for this little Dell. The author of optiplower runs a 3050 Micro from a 24 V industrial supply and describes the same 800 MHz limit when the computer can’t determine the available power. Building another board was more trouble than I wanted. That’s why the power supply keeps turning up in my Libreboot story.

If the CPU stays at 800 MHz under load, note how the machine identifies the adapter and try a known good one specified for that model. An idle clock speed on its own tells you very little. My test can’t establish which serial numbers the firmware accepts or whether Wi-Fi cards are subject to a similar restriction.[^6]

## Which album disappeared after a restart?

[On the website](https://linux.diyaudio.rs/en/audio/#biblioteka)

In April 2026 Asim wanted to enter two paths in Album Player. I suggested one per line. Four days later he reported that this didn’t work on his setup. The next idea was to give the player a single parent directory containing music from both drives.

Play one track from each drive and note the two paths. After a restart, before refreshing the library, open those same files in Thunar. If the first plays and the other only appears once you click the drive, you have a useful lead. Was the second drive mounted at the same path when the player scanned the library?

If both files open in Thunar, check the directory Album Player scans and the account it runs under. Your login may have access to a network folder that the service cannot read. Rescan once the player can reach both albums.[^7]

## What did we do yesterday around five?

[On the website](https://linux.diyaudio.rs/en/development/#juce)

I was working on an Android kernel. I knew what I wanted, I knew we’d done it yesterday around five and I knew it was in the chat. I spent twenty minutes scrolling through my own conversation. So much for having everything saved.

In May I wrote on the forum about retrieving your own old texts for a local model. In August I described how I work with agents. Here’s why I care about the order in which they read the material.

On 4 March 2023 I wrote down what I thought I heard while switching kernels. Seventeen days later, in another thread, I corrected myself about CPU temperature and said I could barely hear a difference. Give an agent only the first post and it might even convince me I’d proved something.

For R5.4, comparing the contents of two images was one job. Getting from a clean clone to a running desktop was another. Then I wanted a photo of my DAC. We ended up searching the forums for Nixie and me. We even found the post explaining who returned the plastic case to whom. If you want to know how the metal one sounds to me, you’ll still have to ask me.[^8]

## What we tested on earlier releases

I installed R5.4 on the Dell and played music under maximum load without hearing a dropout. The [USB measurements](BIT-PERFECT.en.md) came from a locally modified R5.1. You can check the [build procedure](BUILD.en.md) and [which DAC is in the photos](DAC.en.md) separately.[^9]

## Notes and original posts

[^1]: [Mikorist #246](https://www.diyaudio.rs/topic/7632-it-razno/?comment=318650&do=findComment) · [Why I built my own audio Linux (Serbian)](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/) · [Mikorist #36](https://www.diyaudio.rs/topic/55-linux-distribucija-za-audio-aplikacije/?comment=3461&do=findComment) · [Mikorist #95](https://www.diyaudio.rs/topic/591-linux/?comment=166615&do=findComment)

[^2]: [Mikorist #38](https://www.diyaudio.rs/topic/8185-koji-linux/?comment=303184&do=findComment) · [Mikorist #2037](https://www.diyaudio.rs/topic/1044-pc-kao-izvor-zvuka-tema-mk-ii/?comment=438138&do=findComment) · [Nixie’s USB stick](https://linux.diyaudio.rs/en/history/#nixie-usb)

[^3]: [Mikorist #1224](https://www.diyaudio.rs/topic/1044-pc-kao-izvor-zvuka-tema-mk-ii/?comment=434946&do=findComment) · [Mikorist #3](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=438142&do=findComment) · [Mikorist #130](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=438463&do=findComment) · [Mikorist #829](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=480520&do=findComment)

[^4]: [Mikorist #1](https://www.diyaudio.rs/topic/10218-it-bele%C5%BEnica-mikumov-zabavnik/?comment=388406&do=findComment) · [Fernando Corbató’s reply](https://www.takeourword.com/TOW146/page4.html) · [MIT, CTSS, PSN 60](https://people.csail.mit.edu/saltzer/CTSS/CTSS-Documents/PSNs/psn-60.pdf) · [Mikorist #10](https://www.diyaudio.rs/topic/10676-aplayer-linux-instalacija-minimal-edition/?comment=441229&do=findComment) · [Mikorist #9](https://www.diyaudio.rs/topic/10676-aplayer-linux-instalacija-minimal-edition/?comment=441227&do=findComment) · [Mikorist #13](https://www.diyaudio.rs/topic/10676-aplayer-linux-instalacija-minimal-edition/?comment=441236&do=findComment) · [Mikorist #18](https://www.diyaudio.rs/topic/10676-aplayer-linux-instalacija-minimal-edition/?comment=441246&do=findComment)

[^5]: [Mikorist #707](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=469795&do=findComment) · [Hardware and firmware](https://linux.diyaudio.rs/en/hardware/#libreboot)

[^6]: [Mikorist #707](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=469795&do=findComment) · [Dell, power specifications on p. 3](https://i.dell.com/sites/csdocuments/shared-content_data-sheets_documents/en/optiplex-3050-towers-technical-specifications.pdf#page=3) · [jamwaffles/optiplower](https://github.com/jamwaffles/optiplower) · [Two i5-7500T machines](https://www.reddit.com/r/homelab/comments/11o0x5o)

[^7]: [Mikorist #803](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=475250&do=findComment) · [asimze #804](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=475322&do=findComment) · [Mikorist #805](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=475324&do=findComment)

[^8]: [What we did yesterday (Serbian)](https://mikorist.com/superinteligencija-ne-moze-da-zivi-u-chatu/) · [Mikorist #179](https://www.diyaudio.rs/topic/11186-informativne-objave-na-temu-ai/?comment=475961&do=findComment) · [How I work with AI (Serbian)](https://mikorist.com/moj-ai-nema-jedan-prompt-ima-operativni-sistem/) · [Mikorist #249](https://www.diyaudio.rs/topic/11186-informativne-objave-na-temu-ai/?comment=477183&do=findComment) · [Mikorist #184](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=439095&do=findComment) · [Mikorist #2480](https://www.diyaudio.rs/topic/1044-pc-kao-izvor-zvuka-tema-mk-ii/?comment=440463&do=findComment) · [Mikorist #825](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=480483&do=findComment) · [Mikorist #839](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=480533&do=findComment) · [Nixie, Hi-Files #519](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/21/#comment-857534)

[^9]: [Mikorist #829](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=480520&do=findComment) · [Why I built my own audio Linux (Serbian)](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/)
