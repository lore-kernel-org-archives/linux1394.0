From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: RE: rawiso update & documentation
Message-ID: <003501c27ea8$d47f4030$2b416b82@ai.sri.com>
MIME-Version: 1.0
In-Reply-To: <m3wuo4dn18.fsf@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 09:46:01 2002
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <hogsberg@users.sourceforge.net>, Dan Maas <dmaas@maasdigital.com>
Cc: Manfred Weihs <weihs@ict.tuwien.ac.at>, linux1394-devel@lists.sourceforge.net

Kristian, I use video1394, and so do a lot of other folks with uncompressed
video cameras.  If the same functionality is available through the hpsb_iso
interface, that would be great, and I could switch my code.  The biggest
need is the ability to queue up frame buffers, and tell when they've been
filled, hopefully in non-blocking mode.

But, I would ask not to kill video1394 for 2.4.x kernels.  It would mean a
lot of switchover at a late  date in this version's life.

CHeers --Kurt

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of
> Kristian Hogsberg
> Sent: Sunday, October 27, 2002 5:33 AM
> To: Dan Maas
> Cc: Manfred Weihs; linux1394-devel@lists.sourceforge.net
> Subject: Re: rawiso update & documentation
>
>
> Dan Maas <dmaas@maasdigital.com> writes:
>
> [...]
>
> > It occurred to me that we might be able to eliminate a ton of kernel
> > code by switching dv1394 and video1394 to use the new hpsb_iso
> > interface (the kernel-level counterpart of rawiso). I'll look into
> > this as an option later.
>
> If you want to do a clean break, I think we should kill off completely
> at least video1394 and possibly also dv1394, if you can provide
> similar functionality in rawiso.  I've been maintaining video1394 on
> and off, and I don't know of any applications using it, so it's a pain
> to work with, because you can't really test your changes.
>
> Kristian
>
>
>
>
> -------------------------------------------------------
> This SF.net email is sponsored by: ApacheCon, November 18-21 in
> Las Vegas (supported by COMDEX), the only Apache event to be
> fully supported by the ASF. http://www.apachecon.com
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




