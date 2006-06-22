Message-ID: <4499F56C.1010507@raytheon.com>
Date: Wed, 21 Jun 2006 18:42:04 -0700
From: Robert Crocombe <rwcrocombe@raytheon.com>
MIME-Version: 1.0
Subject: Re: [REQUEST] test the influence of linux1394 kernel drivers on
	scheduling latency
References: <449874F8.6070904@joow.be>
In-Reply-To: <449874F8.6070904@joow.be>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: jackit-devel <jackit-devel@lists.sourceforge.net>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, The Linux Audio Developers' Mailing List <linux-audio-dev@music.columbia.edu>, "freebob-devel@lists.sourceforge.net" <freebob-devel@lists.sourceforge.net>

Pieter Palmers wrote:
> Hi all,
> 
> This weekend I've discovered a (serious) kernel scheduling latency issue 
> with the current ieee1394 kernel drivers. Before I submit something 
> about this to lkml, I'd like some more tests. I've been able to 
> reproduce this on two different machines, so I suspect that this is a 
> more general problem.

I tried the tests, but didn't encounter the problem in about 6 total 
hours (1 or 2 hours, then a break, then about 4 hours) of runtime.

Here's the results from the longer run:

spanky:# ./latency_histogram -p 80 -n 128 -t 1 -s 1
Histogram size: 128 bins, bin size: 1us, last bin: 128us
aquiring RT scheduling with priority 80 ...
getting cpu speed...
2800002379.026 Hz (2800.002 MHz)
Sleeping for 1us between timer reads...
Running, press CTRL-C to stop...
  (+) New maximum: 36 cycles, 0.012857
  (-) New minimum: 16 cycles, 0.005714
  (-) New minimum: 15 cycles, 0.005357
  (+) New maximum: 37 cycles, 0.013214
  (+) New maximum: 53 cycles, 0.018929
  (+) New maximum: 338 cycles, 0.120714
  (+) New maximum: 341 cycles, 0.121786
  (+) New maximum: 396 cycles, 0.141428
  (+) New maximum: 406 cycles, 0.145000
  (+) New maximum: 429 cycles, 0.153214
  (+) New maximum: 623 cycles, 0.222500
  (-) New minimum: 14 cycles, 0.005000
  (+) New maximum: 752 cycles, 0.268571
  (+) New maximum: 30434 cycles, 10.869276
  (+) New maximum: 86796 cycles, 30.998545
# of iterations: 14536538
max. difference: 86796 cycles, 30.998545us
min. difference: 14 cycles, 0.005000us
avg. difference: 16 cycles, 0.005915us

Histogram
---------
  =<        1us:        0
         1us   : 14536500
                      ...
         6us   :        6
         7us   :        5
         8us   :       11
         9us   :       10
        10us   :        1
        11us   :        1
        12us   :        1
                      ...
        22us   :        2
                      ...
        31us   :        1
                      ...
  >=      128us:        0


This is running on a 4 processor Opteron box (2.8GHz as you can see) w/ 
8GB of RAM and a pair of SCSI disks in RAID5.  We're using the Indigita 
card:

http://www.indigita.com/products/hostadapters/idt804pci.html

which uses the TI chipset.

This box is running the 2.6.16-rt28 kernel.

I had to tweak the code some to work correctly on this x86_64 box.  I 
needed the x86_64 rdtscll() macro from asm-x86_64/msr.h in the Linux 
kernel: I was just getting 32-bits of counter which resulted in 
(alternately):

29807306608783654912.000 Hz (29807306608783.652 MHz)

or

-7426931558223514624.000 Hz (-7426931558223.515 MHz)

As much as I'd like a 30 exaHertz processor...

Also, with my setup you can't usleep() faster than the scheduler tick at 
1000 Hz (I changed it from the default 100 Hz), so the #iterations is 
off by 1000: i.e., I really ran for 14.5e3 seconds, not 14.5 seconds, 
because I couldn't sleep 1E6 times (1us) but only 1E3 times (1kHz) per 
second.  You can see this in the nanosleep() manpage.

-- 
Robert Crocombe
rwcrocombe@raytheon.com




