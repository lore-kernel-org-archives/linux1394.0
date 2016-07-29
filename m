Date: Fri, 29 Jul 2016 14:40:30 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [libdc] isochronous bandwidth
Message-ID: <20160729144030.5e24ad34@kant>
In-Reply-To: <1469793779.31541.4.camel@moe>
References: <nnfe87$kt0$1@ger.gmane.org>
	<1469793779.31541.4.camel@moe>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <ddsf@douxchamps.net>, "Matwey V. Kornilov" <matwey.kornilov@gmail.com>
Cc: libdc1394-devel@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

On Jul 29 Damien Douxchamps wrote:
> On Fri, 2016-07-29 at 14:21 +0300, Matwey V. Kornilov wrote:
> > Could you recall me what happens when an application crashes after 
> > ieee1394 video stream is started?
> > As far as I remember, bandwidth remains allocated and there is 
> > dc1394_reset_bus application to cope with it. Right?  
> 
> IIRC with anything but a really old kernel the bandwidth is freed when
> the application exits/dies/crashes. I do remember using dc1394_reset_bus
> but it seems to be in previous life...
> 
> Could linux1394-devel confirm this?

Confirmed.

If the video1394 + libraw1394 backend is used, which is only possible on
really old kernels, then an application crash will typically leave
isochronous channel + bandwidth allocations in place.  Having software
triggering a 1394 bus reset would clean that up.

Nowadays, libdc1394 uses the "juju" backend an Linux.  In this backend,
isochronous channel and bandwidth are allocated via the
FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE ioctl.  This ioctl guarantees that the
kernel will deallocate previously allocated isochronous resources when the
file descriptor is closed (if the application did not deallocate them
itself before closing the file descriptor).  This covers also the case of
a crash of the application.
-- 
Stefan Richter
-======----- -=== ===-=
http://arcgraph.de/sr/



