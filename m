From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: RE: rawiso update & documentation
Message-ID: <004501c27ece$a1a17130$2b416b82@ai.sri.com>
MIME-Version: 1.0
In-Reply-To: <20021028170718.A21887@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 14:16:05 2002
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

Dan, a frame of video can contain a lot of info -- for example, 640x480
YUV422 has about 600KB.  That's a lot of packets.  There's an OHCI mode that
allows you to specify all of the data from one frame's worth of packets be
deposited into a single buffer, by DMA, with zero CPU intervention.  The
frames are delimited by a sync bit in the packet headers.

If you give me the 600 or so packets that make up a frame, then I have to
copy their contents into a buffer to make a contiguous frame, which is
prohibitively expensive.

DV has a compression of about 6:1 over an uncompressed stream, so it's not
so bad to deal with individual packets.

Does the proposed raw iso API support the frame-per-buffer handling of the
current video1394/ohci1394 drivers?

Cheers --Kurt

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Dan
> Maas
> Sent: Monday, October 28, 2002 2:07 PM
> To: Kurt Konolige
> Cc: linux1394-devel@lists.sourceforge.net
> Subject: Re: rawiso update & documentation
>
>
> * Kurt Konolige (konolige@AI.SRI.COM) wrote:
> > Having looked at the discussion of the new rawiso implementations, and
> > without having looked at the code, I was wondering if anyone could say
> > whether the video1394 functionality is present:
>
> I have not worked with video1394 very much, but I am pretty sure
> rawiso provides a superset of its capabilities.
>
> I would be able to give a better answer if you could define what you
> mean by a "frame" of video. I am used to thinking in terms of
> isochronous packets.
>
> rawiso provides a ringbuffer of packets which are mmap'ed to user
> space. The libraw1394 API is actually very simple; all you see is a
> constant stream of packets. (it is "zero copy", in the sense that you
> get direct access to the DMA buffer)
>
> > Especially, I'm concerned with getting a "no-copy" interface to
> > video frames, with low-cpu overhead (one frame per buffer).  The
> > message about the iso loop handling 1000 packets before returning is
> > a little scary...
>
> Batching ISO packets should not be scary - it allows much better
> performance than an API that would make one syscall per packet!! It is
> much more efficient to batch up a few hundred packets and send them to
> the driver all in one go.
>
> I was just recording and playing back a lot of DV video today with
> rawiso. CPU usage was steady at around 10% or so (Athlon 1.3GHz).
>
> Regards,
> Dan
>
>
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




