Date: Fri, 4 Sep 2009 21:18:31 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Ooops with 2.6.31-rc7
In-Reply-To: <4AA144D1.7030109@cam.ac.uk>
Message-ID: <tkrat.c508979b9af656c0@s5r6.in-berlin.de>
References: <4AA119A5.9000105@cam.ac.uk>
	<tkrat.c6382d44c1c0be7c@s5r6.in-berlin.de> <4AA144D1.7030109@cam.ac.uk>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Cameron <jic23@cam.ac.uk>
Cc: linux1394-devel@lists.sourceforge.net

Jonathan Cameron wrote:
> Machine is working fine with 2.6.30.5 and as it is in a live
> experiment (which had a rather large gap this afternoon - oops)

OK, so let's take a look at the post 2.6.30 updates to firewire.

Instead of my ohci_cancel_packet suggestion, please try revert commit
6fdc03709433ccc2005f0f593ae9d9dd04f7b485 "firewire: core: do not DMA-map
stack addresses".  I.e. reverse-apply
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commitdiff_plain;h=6fdc03709433ccc2005f0f593ae9d9dd04f7b485
on top of 2.6.31-rc* when you get a chance to crash a test box again.

Curse.  Coriander works nice here on an AMD x86-64 box, but only
segfaults on a recently installed Intel x86-32 box with same program/
library/ kernel versions.  It somewhat works there on video1394,
receives video but is unable to show the live preview window due to an
issue with SDL.

Anyway.  I now tried grab_gray_image instead and got 1x loss of keyboard
(mouse still worked), and 2x instant system freeze.  After I reverted
above mentioned patch, grab_gray_image repeatedly works.
-- 
Stefan Richter
-=====-==--= =--= --=--
http://arcgraph.de/sr/




