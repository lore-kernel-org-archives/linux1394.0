From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso update & documentation
Message-ID: <20021028172831.A21932@morpheus>
References: <20021028170718.A21887@morpheus> <004501c27ece$a1a17130$2b416b82@ai.sri.com>
Mime-Version: 1.0
In-Reply-To: <004501c27ece$a1a17130$2b416b82@ai.sri.com>; from konolige@AI.SRI.COM on Mon, Oct 28, 2002 at 02:09:05PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 14:29:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: linux1394-devel@lists.sourceforge.net

* Kurt Konolige (konolige@AI.SRI.COM) wrote:
> Dan, a frame of video can contain a lot of info -- for example, 640x480
> YUV422 has about 600KB.  That's a lot of packets.  There's an OHCI mode that
> allows you to specify all of the data from one frame's worth of packets be
> deposited into a single buffer, by DMA, with zero CPU intervention.  The
> frames are delimited by a sync bit in the packet headers.

Aha, I see. I am not very familiar with this form of
reception. (rawiso at this point only uses packet-per-buffer mode). I
think you could accomplish what you need with the rawiso API, though
it might not be as straightforward as the single buffer method.

I could offer an alternative to raw1394_iso_recv_start() that takes a
sync tag rather than a cycle number to start on.

Or, it may make sense to just separate this kind of batch-receive
functionality into a totally separate API.

raw1394_iso_recv_begin_batch() or something...

> If you give me the 600 or so packets that make up a frame, then I
> have to copy their contents into a buffer to make a contiguous
> frame, which is prohibitively expensive.

What exactly are you doing with the data? If you are saving it to a
file, or displaying it on screen, you'll need to copy it once
anyway. Two copies is only slightly more expensive than one copy due
to the CPU cache.

It is good to hear comments from other users of isochronous
transmission. I am mostly focused on IEC 61883 streaming, so you can
see that the API is biased in that direction...

(people have been talking about deprecating video1394 but I don't
really think that's appropriate anytime soon. Obviously it provides
good features that people are using intensively. The reason I am
introducing rawiso is that I find video1394 to be pretty much useless
for IEC 61883 applications, which have specific requirements for
latency and packet timestamping)

Regards,
Dan



