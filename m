Message-ID: <4B5E9D8E.3010804@ladisch.de>
Date: Tue, 26 Jan 2010 08:45:18 +0100
From: Clemens Ladisch <clemens@ladisch.de>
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
In-Reply-To: <tkrat.4e8598ce0a59e1b3@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

Stefan Richter wrote:
> Interestingly enough, my VIA VT6306 does not feature any cycle timer
> related bug.

What revision is this (or what is actually written on the chip)?  There
are many VIA models that use the same PCI ID.

> All controllers were tested on a 2.5 GHz Phenom X4 with x86-64 kernel
> and userland, except the Agere one which was tested on a 2.3 GHz Core 2
> Duo with x86-32 kernel and userland.  From each controller, my test
> program took about 30.000.000 samples in 60 seconds, except for the
> Agere FW323 which yielded only about 20.000.000 samples and the VIA
> VT6306 which yielded only about 10.000.000 samples.

My VT6306 (actually VT6308P, lspci says "rev c0"), without and with
my fix:

36758 cycleOffset backwards out of 38589886 samples (9.53e-04)
0 cycleCount backwards (0.00e+00)
0 cycleSeconds backwards (0.00e+00)

0 cycleOffset backwards out of 14319367 samples (0.00e+00)
0 cycleCount backwards (0.00e+00)
0 cycleSeconds backwards (0.00e+00)

My machine is a 2.5 GHz Phenom X4 with x86-64 kernel and userland, too,
but I have no other controller to compare.

> Perhaps there is a connection between the relative slowness of my VT6306
> and its ability to return a monotonically increasing cycle time at all
> times.

Looks like this was 'optimized' in my controller revision.


Best regards,
Clemens



