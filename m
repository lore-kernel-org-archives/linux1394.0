Message-ID: <4B77EADD.4010405@s5r6.in-berlin.de>
Date: Sun, 14 Feb 2010 13:21:49 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: read_cycle_timer backwards for sub-cycle 0000, 0001
References: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>
	<4B3BE2B7.5030301@s5r6.in-berlin.de>
	<4B4AE827.8090205@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001112115100.4054@org-pc51.fy.chalmers.se>
	<4B541DE6.7070004@ladisch.de> <4B546B9E.5010509@s5r6.in-berlin.de>
	<4B56C59A.9090902@ladisch.de>
	<alpine.DEB.1.10.1001241314270.11880@org-pc51.fy.chalmers.se>
	<tkrat.4e8598ce0a59e1b3@s5r6.in-berlin.de>
	<4B5E9D8E.3010804@ladisch.de>
In-Reply-To: <4B5E9D8E.3010804@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

Clemens Ladisch wrote:
> Stefan Richter wrote:
>> Interestingly enough, my VIA VT6306 does not feature any cycle timer
>> related bug.
> 
> What revision is this (or what is actually written on the chip)?  There
> are many VIA models that use the same PCI ID.

It is a CardBus card; I cannot read the stamp on the chip without
destroying the metal enclosure first.  lspci -nn shows it as "VIA
Technologies, Inc. VT6306 Fire II IEEE 1394 OHCI Link Layer Controller
[1106:3044] (rev 46)".

*However*, when I tested this card again today,
  - the speed of the ioctl was the same as with other cards,
  - the card showed the bug with a probability of 9.6e-4 just like
    your VT6308.
I wonder why this was different in the previous tests even though I
reran them several times and each test had a fairly long duration.

>> All controllers were tested on a 2.5 GHz Phenom X4 with x86-64 kernel
>> and userland, except the Agere one which was tested on a 2.3 GHz Core 2
>> Duo with x86-32 kernel and userland.  From each controller, my test
>> program took about 30.000.000 samples in 60 seconds, except for the
>> Agere FW323 which yielded only about 20.000.000 samples and the VIA
>> VT6306 which yielded only about 10.000.000 samples.
> 
> My VT6306 (actually VT6308P, lspci says "rev c0"), without and with
> my fix:
> 
> 36758 cycleOffset backwards out of 38589886 samples (9.53e-04)
> 0 cycleCount backwards (0.00e+00)
> 0 cycleSeconds backwards (0.00e+00)
> 
> 0 cycleOffset backwards out of 14319367 samples (0.00e+00)
> 0 cycleCount backwards (0.00e+00)
> 0 cycleSeconds backwards (0.00e+00)
> 
> My machine is a 2.5 GHz Phenom X4 with x86-64 kernel and userland, too,
> but I have no other controller to compare.

I tried your patch with vendor IDs of ALi and NEC added.
ALi 10b9:5253 before and after:

  3280 cycleOffset backwards out of 36855589 samples (8.90e-05)
  60 cycleCount backwards (1.63e-06)
  0 cycleSeconds backwards (0.00e+00)

  0 cycleOffset backwards out of 13373181 samples (0.00e+00)
  0 cycleCount backwards (0.00e+00)
  0 cycleSeconds backwards (0.00e+00)

NEC 1033:00cd before and after:

  1100 cycleOffset backwards out of 29839752 samples (3.69e-05)
  16 cycleCount backwards (5.36e-07)
  0 cycleSeconds backwards (0.00e+00)

  0 cycleOffset backwards out of 10728926 samples (0.00e+00)
  0 cycleCount backwards (0.00e+00)
  0 cycleSeconds backwards (0.00e+00)

VIA 1106:3044 before and after:

  28461 cycleOffset backwards out of 29722815 samples (9.58e-04)
  0 cycleCount backwards (0.00e+00)
  0 cycleSeconds backwards (0.00e+00)

  0 cycleOffset backwards out of 10672478 samples (0.00e+00)
  0 cycleCount backwards (0.00e+00)
  0 cycleSeconds backwards (0.00e+00)
-- 
Stefan Richter
-=====-==-=- --=- -===-
http://arcgraph.de/sr/



