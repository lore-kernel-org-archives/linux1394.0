Subject: Re: rawiso update & documentation
References: <20021025233437.A15431@morpheus>
	<3DBADF52.2040609@ict.tuwien.ac.at> <20021026144542.A16521@morpheus>
	<20021026152431.A16615@morpheus>
	<m3wuo4dn18.fsf@localhost.localdomain>
	<1035723228.1924.61.camel@lotte>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <1035723228.1924.61.camel@lotte>
Message-ID: <m3n0p0dl2s.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 27 05:17:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Justin Cormack <justin@street-vision.com>
Cc: Kristian Hogsberg <hogsberg@users.sourceforge.net>, Dan Maas <dmaas@maasdigital.com>, Manfred Weihs <weihs@ict.tuwien.ac.at>, linux1394-devel@lists.sourceforge.net

Justin Cormack <justin@street-vision.com> writes:

> On Sun, 2002-10-27 at 13:33, Kristian Hogsberg wrote:
> > Dan Maas <dmaas@maasdigital.com> writes:
> > 
> > [...]
> > 
> > > It occurred to me that we might be able to eliminate a ton of kernel
> > > code by switching dv1394 and video1394 to use the new hpsb_iso
> > > interface (the kernel-level counterpart of rawiso). I'll look into
> > > this as an option later.
> > 
> > If you want to do a clean break, I think we should kill off completely
> > at least video1394 and possibly also dv1394, if you can provide
> > similar functionality in rawiso.  I've been maintaining video1394 on
> > and off, and I don't know of any applications using it, so it's a pain
> > to work with, because you can't really test your changes.
> 
> er, libdc1394 uses video1394. In fact that is probably the main use. If
> libdc1394 is ported to rawiso that would be fine...

Okay, if it's primarily libdc1394, I definately think we should port
it and get rid of video1394.

Kristian




