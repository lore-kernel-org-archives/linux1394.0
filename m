From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Packet per buffer mode
Message-ID: <20030109103536.A23931@morpheus>
References: <1042115885.1750.10.camel@jeckle> <20030109095742.A23877@morpheus> <1042125830.3911.7.camel@jeckle>
Mime-Version: 1.0
In-Reply-To: <1042125830.3911.7.camel@jeckle>; from mxs@adv.sonybpe.com on Thu, Jan 09, 2003 at 03:23:51PM +0000
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  9 07:36:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathew Spencer <mxs@adv.sonybpe.com>
Cc: linux1394-devel@lists.sourceforge.net

* Mathew Spencer (mxs@adv.sonybpe.com) wrote:
> Will it work with packet sizes from as small as the ARP (32 bytes)
> up to the maximum MTU size of 4096?  I still have a feeling that
> packet_per_buffer mode would suit this better.

I see - if large packets are common also, then buffer-fill mode would
be wasteful...

> If you would like to give me some pointers I desperately need to get
> this code working so I could undertake the implementation myself?

dv1394 is the only driver that does isochronous reception in
packet-per-buffer mode. You could copy some code from there...

Note that historically there have been several ways to do isochronous
transmission and reception in Linux ieee1394-

The first way, which we now refer to as the "old API," is supported
at the driver level in ohci1394 and pcilynx, and exported to
user-space through raw1394. This is libraw's "iso_start_write()" and
"set_iso_handler()" API.

The old API had a number of limitations (like no cycle tracking and no
zero-copy transmission), which inspired the development of several
protocol-specific isochronous drivers. These include video1394 (a
generic buffer-fill driver), dv1394 (a packet-per-buffer driver
specifically designed for working with DV), and amdtp. Note that all
of these drivers only work on OHCI hardware, and hook into ohci1394's
interrupt handling with the iso_tasklet interface. (This is probably
your best bet for the moment...)

I have recently been working on a new API ("rawiso") that should
eventually replace the "old" raw1394 API for all isochronous
applications on all hardware. We have not reached that goal yet since
there is currently no support for rawiso in the PCILynx driver, and
also the API needs to become a little more flexible before it can
completely handle all isochronous applications. (as you have noticed
:)

rawiso is sort of my own pet project but of course I wouldn't refuse
help from others :). If you want to go that route, you could implement
>1 buffer per page in the reception code quite easily; however, I have
not really thought through all the implications of going back to
packet-per-buffer mode. (we still need to keep buffer-fill mode as an
option to get single-context multi-channel reception). I am planning
to take some time this weekend to clean up the rawiso code a bit -
I'll see what we can do about packet-per-buffer.

Regards,
Dan



