Subject: Re: rawiso update & documentation
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20021028172831.A21932@morpheus>
References: <20021028170718.A21887@morpheus>
	<004501c27ece$a1a17130$2b416b82@ai.sri.com> 
	<20021028172831.A21932@morpheus>
Message-Id: <1035849488.729.78.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 16:05:07 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Kurt Konolige <konolige@AI.SRI.COM>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2002-10-28 at 17:28, Dan Maas wrote:
> * Kurt Konolige (konolige@AI.SRI.COM) wrote:
> > Dan, a frame of video can contain a lot of info -- for example, 640x480
> > YUV422 has about 600KB.  That's a lot of packets.  There's an OHCI mode that
> > allows you to specify all of the data from one frame's worth of packets be
> > deposited into a single buffer, by DMA, with zero CPU intervention.  The
> > frames are delimited by a sync bit in the packet headers.
> 
> Aha, I see. I am not very familiar with this form of
> reception. (rawiso at this point only uses packet-per-buffer mode). I
> think you could accomplish what you need with the rawiso API, though
> it might not be as straightforward as the single buffer method.
> 
> I could offer an alternative to raw1394_iso_recv_start() that takes a
> sync tag rather than a cycle number to start on.

Yes, that is exactly what is needed. Digital Camera uses the sync field
of iso packet header to indicate start-of-frame. This works great in
buffer fill mode because there are no empty packets. The rate is
adjusted by varying the packet size depending upon the format/resolution
of the video. So, you can program exactly the number of descriptor
blocks needed to fill a single buffer, but you then need to tell DMA to
to wait for that sync field (the w field of INPUT_MORE).

It is still possible to use a packet-oriented approach. It is possible
using exising raw1394 to capture from Digital Camera because it retains
the iso header for applications to check for the sync tag. However, many
in this field need the lowest latency possible. Therefore, the mmap
feature of video1394 has been very critical in conjunction with its
ability to indicate the number of ready buffers (frames). Using this, an
application (libdc1394) is able to skip the intermediate ready frames,
and deliver just the latest one. (libdc1394 has another mode that allows
an application to receive every frame if that is more desirable for the
application.) I am not sure if we can achieve the same level of low
latency using the new rawiso API.

> What exactly are you doing with the data? If you are saving it to a
> file, or displaying it on screen, you'll need to copy it once
> anyway. Two copies is only slightly more expensive than one copy due
> to the CPU cache.

I think you would be blown away by the applications! People use it for
stereo imaging, digital microscopy, robotics, machine vision, etc. In
any case, I don't know the details of the low latency applications.

> It is good to hear comments from other users of isochronous
> transmission. I am mostly focused on IEC 61883 streaming, so you can
> see that the API is biased in that direction...

Unfortunately, I can not keep up to spot these issues! But it's
definitely not too late.

> (people have been talking about deprecating video1394 but I don't
> really think that's appropriate anytime soon. Obviously it provides
> good features that people are using intensively. The reason I am
> introducing rawiso is that I find video1394 to be pretty much useless
> for IEC 61883 applications, which have specific requirements for
> latency and packet timestamping)

We are talking about deprecating it for kernel 2.6, which is not that
soon. It will be maintained for kernel 2.4, however. I understand there
are pci_dma issues in the current video1394 that prevent it from being
used in kernel 2.5+ anyway.





