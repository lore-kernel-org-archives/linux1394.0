From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Minimize the latancy of DVTS
Message-ID: <20030226200152.A23153@morpheus>
References: <20030226182811.A23007@morpheus> <NDBBLGIKBJENLAMOLFHGMEMJBIAB.mknecht@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <NDBBLGIKBJENLAMOLFHGMEMJBIAB.mknecht@controlnet.com>; from mknecht@controlnet.com on Wed, Feb 26, 2003 at 04:21:25PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 17:03:22 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Mark Knecht (mknecht@controlnet.com) wrote:
> > I am having trouble understanding why the "cycle offset" field is a
> > necessary part of an 1394 bus timestamp.
> 
> What if you want presentation time to be a non-multiple of 125uS? I'm not a
> DV guy at all, but aren't there multiple standards around the world? (25,
> 29.97, 30, 60HZ, etc.) I think that 125uS presentation times doesn't give
> you exact placement of a new MPEG2-TS does it? You can have NTSC and PAL
> devices on the same bus. Right? (Different streams of the same raw data.)

I don't think it matters. Video is not "presented" as a continuous
stream, it's made up of frames. In any DV hardware there will be a
buffer that collects incoming DV data, decompresses it, and writes the
pixels to a frame buffer (from which the video display is
generated). It shouldn't matter at what rate the DV data comes in, as
long as the entire frame arrives before it needs to be displayed.

Theoretically it shouldn't matter whether the 250 DV packets that make
up an NTSC frame come in at a uniform rate, or arrive nearly
simultaneously. The only thing that matters is that all 250 packets
arrive before the frame needs to be shown.

There are a few practical considerations though. First, the buffer for
DV packets may be small - it's not going to be larger than a frame, so
you can't send an entire movie in one bus cycle, you'd overflow the
buffer :). In fact I'd guess that typical buffers are not even large
enough to hold one frame; the DV codec operates by streaming blocks of
pixels that are smaller than the full image. Also, there is some
latency for decompressing the DV pixels. If a DV packet arrives just
before the device needs the frame, there won't be enough time to
decompress it.

MPEG works similarly. The receiver contains a buffer for MPEG
packets. It can't produce the next frame of video until it has all of
the coded pixels or motion vectors; but it shouldn't matter when they
arrive, as long as they all arrive before the deadline. MPEG has its
own timestamp/synchronization mechanism (the PCR), so it shouldn't
depend on 1394 timestamps at all.

In high-end MPEG production, buffer-fill rate is monitored
carefully. e.g. DVD players have a fixed-size buffer for video
packets, while the actual data rate of the stream may be variable
(VBR). DVD authoring shops must take care to encode the DVD MPEG
stream so that it never over- or under-flows the DVD player's buffer.

I think I can summarize all this: I think of 1394 (IEC 61883) as a
transport mechanism, entirely separate from the data stream it
carries. As long as data is transmitted at roughly the correct rate,
the receiver shouldn't care about 1394 bus cycles at all... The same
way that web browsers don't care how a HTML file is packetized over
TCP/IP, they just care about the contents of the file. (with the
important difference that the web server doesn't have to worry about
filling the browser's "HTML buffer" at the correct rate :)

> Also, what about uncompressed video?

As far as I know, the uncompressed video 1394 formats do not specify a
guaranteed frame rate, they just send frames when a triggering
condition is set, or simply "as fast as possible." 

Regards,
Dan



