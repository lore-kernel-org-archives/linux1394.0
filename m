From: Bill Fink <billfink@mindspring.com>
Subject: Re: Prepare for the worst...API breakage coming
Message-Id: <20030208210406.6d565957.billfink@mindspring.com>
In-Reply-To: <20030208193638.A26189@morpheus>
References: <20030208074152.GC704@phunnypharm.org>
	<1044723976.769.25.camel@kino.dennedy.org>
	<20030208193638.A26189@morpheus>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  8 18:05:02 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: dan@dennedy.org, bcollins@debian.org, linux1394-devel@lists.sourceforge.net

On Sat, 8 Feb 2003, Dan Maas wrote:

> > > I am centralizing all the ioctl's in an ieee1394-ioctl.h header to
> > > make it easy to access. I am trying a patched libdc1394 with
> > > video1394 (backported PCI DMA routines for 2.4 aswell). Once I
> > > commit this, everyone can catch up. I want to make sure Linus and
> > > Marcelo approve the ioctl base I have first.
> 
> OK. Dan, let's make sure to change the API version of dv1394, so old
> software doesn't just break mysteriously. And, let's add a check to
> print a warning if some program tries to call the "old" ioctls...
> 
> Ben, is there a way to detect calls to the "old" ioctls and forward
> them to the new ones? I don't mind kernel 2.5 and rawiso breaking, but
> I had really hoped that the kernel 2.4 dv1394 API would not
> change. I'd hate to have users find their software broken after an
> innocuous kernel upgrade... IMHO going from 2.4.20 to 2.4.21 or
> whatever should not break user-space, regardless of how important the
> change might seem.

Let me second that.  The xine developers just added rawdv support,
and I added some code to support live streams, which you can use by:

	xine -p /dev/ieee1394/dv/host0/NTSC/in#demux:rawdv

This just treats /dev/ieee1394/dv/host0/NTSC/in as a file.  I can
now finally watch a live rawdv stream (TV or pre-recorded VHS tape
via a VCR and a Sony converter box that feeds the FireWire connection
to my dual 500 MHz G4) with a decent frame rate that gives nice smooth
video (the rawdv audio isn't supported yet but hopefully the xine
developers will add the necessary audio decoder soon).

It would be really bad if this were to break because of upgrading
to a new kernel, although I admit I don't know much about the internals
of dv1394, so I don't know if the API changes being made would actually
have any effect on the xine application.

						-Bill



