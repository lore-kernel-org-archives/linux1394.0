Message-ID: <4CEB96D1.6010102@ladisch.de>
Date: Tue, 23 Nov 2010 11:26:25 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: AR rewrite
References: <4CE4E5AD.6060100@ladisch.de>	
	<1290396143.24787.1.camel@maxim-laptop>
	<4CEA73BF.6060400@ladisch.de> <1290485181.6743.12.camel@MAIN>
In-Reply-To: <1290485181.6743.12.camel@MAIN>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Maxim Levitsky <maximlevitsky@gmail.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Maxim Levitsky wrote:
> For the only test that I did so far (and repeated it today), it crashes
> under a stress load of udp packets sent from desktop to laptop.
> Both sides run the code.
> Desktop is 32-bit (but 64 bit capable), laptop 64-bit
> Desktop has 1G of memory, laptop 2G, so no fancy IOMMUs are used.
> 
> I reproduced the crash under heavy udp/tcp stream from desktop
> (but didn't test other direction yet).
> 
> The code hits the BUG_ON in ar_context_tasklet 'BUG_ON(p > end);'

This is on the desktop, with the TI controller?

I guess I'll have to add lots of paranoid checks.

> Also I see a lot of
> 'firewire_net: fwnet_write_complete: failed: 12' errors,

0x12 is RCODE_BUSY.  I'd guess this indicates that the AR context on the
other machine has gone dead, or that the controller thinks there is not
enough free space in the AR buffers.

> One thing that could explain things that you tap into TX status fields
> at the end of descriptor.
> Since its possible not to use them at all, what if hardware has bugs and
> doesn't set them properly....

According to a strict reading of the OHCI spec, the driver must read the
TX status and deduce earlier res_count values from that (because when a
packet is split over three buffers, the middle descriptors does not get
updated).  But since this is the only change when interpreting the
descriptors, this looks like it might be the problem.

> And just prior to crash I plenty of
> firewire_core: Unsolicited response (source ffc0, tlabel a)'

The timestamps don't look like one corruption, but as if new packets
arrive regularly.  It might be possible that the laptop's controller
blocked sending packets for some time previsouly.

Are there any messages on the laptop?


Regards,
Clemens



