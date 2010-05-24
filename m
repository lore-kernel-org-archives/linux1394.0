Message-ID: <4BFA9F50.7040409@s5r6.in-berlin.de>
Date: Mon, 24 May 2010 17:46:24 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Removal schedule of the ieee1394 kernel drivers
References: <201005232350.o4NNoTUE024908@turbo.physics.adelaide.edu.au>
In-Reply-To: <201005232350.o4NNoTUE024908@turbo.physics.adelaide.edu.au>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net

Jonathan Woithe wrote:
> Stefan Richter wrote: 
>>   - not 100% as well as linux1394 as I seem to be able to use larger
>>     buffer sizes under the latter (e.g. 3x 1024) than the former (which
>>     I currently use at 3x 256 basically for desktop audio-out purpose;
>>     unintuitively, larger settings considerably raise the probability of
>>     jackd to die),
> 
> That is *really* odd - as you said, it's paradoxical that small buffers work
> better.  Is the crash in FFADO, or in jackd itself?  Is this on the PC with
> the funky RTC?

Yes.  jackd + alsa or jackd + ffado + linux1394 work OK with 2x 1024 and
3x 1024 respectively.  jackd + ffado + juju, when set to 3x 1024,
quickly lead to a high rate of xruns on a basically idle system, without
any jack client connected.  A subsequent crash is not a crash in that
sense but the backend quitting with "firewire ERR: wait status < 0" at a
random occasion.

Seen with vanilla kernel 2.6.32 and 2.6.34 on an amd64, Gentoo jack
0.118.0, ffado from current 2.0-branch and I think trunk from a while
ago, Phenom II x4, AMD RS780 based board (Asus M3A78-EM), currently
using TI TSB82AA2 controller but I have seen it on other controllers as
well.

Default clock source (/sys/devices/system/clocksource/clocksource0/*) is
tsc, tried hpet today with same result.  Ntpd necessarily switched off
all the time.

------

But now I also tested on a Core 2 duo i945GM based x86-32 box (Mac mini,
first Intel based generation, Agere FW323).  On this one, any buffer
size is usable with juju just as well as with linux1394.  Tested 3x 4096
... 2x 16.  (At the smallest buffer sizes, a tendency to underruns is
exhibited as to be expected, and CPU usage is very high.)

Furthermore, on the Mac mini, playback from xine-lib does *not* exhibit
the annoying gaps that I get on the AMD PC.  On the latter, these gaps
happen with jackd + alsa, jackd + ffado + linux1394, and jackd + ffado +
 juju alike.

So, it turns out that my main PC's clock issues are disturbing jackd
with all of the three backend combinations, but with slightly different
results.

The good news is that linux1394 and juju are equally well usable on my
Mac mini, according to my first tests of today (which of course lack
mid-term/ long-term findings).
-- 
Stefan Richter
-=====-==-=- -=-= ==---
http://arcgraph.de/sr/



