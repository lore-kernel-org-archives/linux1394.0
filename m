From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: RE: rawiso update & documentation
Message-ID: <004801c27ed5$28936f80$2b416b82@ai.sri.com>
MIME-Version: 1.0
In-Reply-To: <20021028172831.A21932@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 15:03:02 2002
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

The vision research community is very interested in preserving the
functionality of frame-per-buffer of ohci1394/video1394; a very similar
interface is the new raw iso API would help.  I think this new API has a
much better structure for dealing with channel assignment and other
bookkeeping involved with ISO streams.

Again, pardon my ignorance on the raw iso API.  Basically, outside of the
bookkeeping stuff, the functionality required is:

1. Queue up buffers of frame size, to be filled with a frame of packets,
delimited by the sync tag
2. Check for buffer status: idle, queued, filled -- with a polling and
waiting interface.

There's a lot of code in video1394.c for setting up the ohci DMA programs to
deposit packets into the frame buffer.  I don't know if this is duplicated
in the raw iso API.

Cheers --Kurt

> -----Original Message-----
> From: Dan Maas [mailto:dmaas@maasdigital.com]
> Sent: Monday, October 28, 2002 2:29 PM
> To: Kurt Konolige
> Cc: linux1394-devel@lists.sourceforge.net
> Subject: Re: rawiso update & documentation
>
>
> * Kurt Konolige (konolige@AI.SRI.COM) wrote:
> > Dan, a frame of video can contain a lot of info -- for example, 640x480
> > YUV422 has about 600KB.  That's a lot of packets.  There's an
> OHCI mode that
> > allows you to specify all of the data from one frame's worth of
> packets be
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
>
> Or, it may make sense to just separate this kind of batch-receive
> functionality into a totally separate API.
>
> raw1394_iso_recv_begin_batch() or something...
>





