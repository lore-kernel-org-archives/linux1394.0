Message-ID: <20080917122339.2755.qmail@stuge.se>
Date: Wed, 17 Sep 2008 14:23:39 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
References: <1219726887.9741.32.camel@pisces.mit.edu>
	<48CB7A60.3080506@s5r6.in-berlin.de>
	<1221325864.3323.3.camel@pisces.mit.edu>
	<tkrat.2eedbb9259a61414@s5r6.in-berlin.de>
	<tkrat.aa8558dbdb641280@s5r6.in-berlin.de>
	<1221348310.3323.20.camel@pisces.mit.edu>
	<48CCCDEB.2080405@s5r6.in-berlin.de>
	<1221451728.3323.50.camel@pisces.mit.edu>
	<48CF6C19.2030304@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <48CF6C19.2030304@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> If there is no notable benefit of dual-buffer mode, then it should
> be removed.

The benefit AIUI is lower latency between each frame grabbed.

Or is the double buffering rather on DIF level? Or somewhere in
between? My wish is for DV frame 2 to be going into the kernel
back-to-back with frame 1 while userspace is processing frame 1.

Compare USB, where many URBs can be queued by userspace, leading to
higher throughput (and lower latency) than when userspace does one
synchronous request at a time. (Because of the scheduling design of
USB.)


> payload concatenation by means of dual-buffer .. only .. with OHCI 1.1

Is FW-323 1.1? I don't have it online ATM, but can check later. (I
suppose it'll be in the PCI prog-if?)

If it's 1.1 I'm fine with this requirement. :)


//Peter



