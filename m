From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Best way to iso receive in kernel space?
Message-ID: <20021023055521.B9646@morpheus>
References: <20021022145345.B8137@morpheus> <3DB5B0E2.9080302@softwarekombinat.de> <3DB613D4.8020900@maasdigital.com> <3DB65BEC.4030106@softwarekombinat.de> <3DB661E8.6090402@softwarekombinat.de>
Mime-Version: 1.0
In-Reply-To: <3DB661E8.6090402@softwarekombinat.de>; from nw@softwarekombinat.de on Wed, Oct 23, 2002 at 10:46:32AM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 23 02:56:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Norbert Wagner <nw@softwarekombinat.de>
Cc: linux1394-devel@lists.sourceforge.net

In any case, V4L2 must add a new data format for compressed DV
frames. There is no way you're going to get a DV codec in the kernel!
=)

DV frames are a fixed size - 120000 bytes (NTSC) or 144000 bytes (PAL)

Both fields are stored together inside the DV frame. One cannot
separate the fields without decompressing the DV data.

I don't think context switches are a big issue. DV capture and
playback are not stressful on the CPU. (they are sensitive to latency,
but that can be mitigated with large buffers).

The data rate for DV is not all that high (3.6 MB/sec). The rawiso
interface is "zero copy", however any useful program will have to make
at least one copy of the incoming or outgoing data.

Regards,
Dan

* Norbert Wagner (nw@softwarekombinat.de) wrote:
> Just a little muttering to myself:
> 
> Norbert Wagner wrote:
> > Dan Maas wrote:
> > 
> >> OK... If it's not too late to change the v4l2 interface, I'd highly 
> >> recommend allowing user-space drivers.
>  >
> > It might just in time, but with some kind of "pipe" device ( the one Dan 
> > Dennedy mentioned yesterday ) it should be possible without any API 
> > changes. V4L2 is kernelspace - only anyway (no userspace libs are 
> > provided by V4L2).
> >
> 
> Thinking of it again: the "pipe-device" approach results in ~6 context switches 
> for each transfered field -> 60*6 = 360 switches/sec for NTSC-fields...
> ( one syscall to queue and one to unqueue a buffer ( at least,  that's the way 
> v4l2 does it )).
> 
> So a kernel-space driver is the new old target again...
> 
> Regards,
> Norbert
> 



