Subject: Re: a userspace ioctl dilemna
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3FFC8BF5.3080602@bitplanet.net>
References: <1073511349.8161.21.camel@kino.dennedy.org>
	 <20040107214213.GA22832@codepoet.org>
	 <1073514031.8155.50.camel@kino.dennedy.org>
	 <20040107222641.GA23648@codepoet.org>  <3FFC8BF5.3080602@bitplanet.net>
Message-Id: <1073516686.8157.74.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  7 15:06:00 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: andersen@codepoet.org, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2004-01-07 at 17:45, Kristian H=F8gsberg wrote:
> Erik Andersen wrote:
> > On Wed Jan 07, 2004 at 05:20:31PM -0500, Dan Dennedy wrote:
> >=20
> >>On Wed, 2004-01-07 at 16:42, Erik Andersen wrote:
> >>
> >>>On Wed Jan 07, 2004 at 04:35:50PM -0500, Dan Dennedy wrote:
> >>>
> >>>>I have moved the popular userspace applications to the new ioctl sche=
me
> >>>>since 2.6.0 is out and it is backwards compatible to 2.4.21 except for
> >>>>one situation. Due to a type check in some distributed <asm/ioctl.h>,
> >>>>the signature on VIDEO1394_TALK_QUEUE_BUFFER changed from
> >>>>
> >>>>#define VIDEO1394_TALK_QUEUE_BUFFER 	\
> >>>>	_IOW ('#', 0x16, sizeof (struct video1394_wait) + \
> >>>>		sizeof (struct video1394_queue_variable))
> >>>>
> >>>>in kernels 2.4.21 and 2.4.22, to
> >>>>
> >>>>#define VIDEO1394_TALK_QUEUE_BUFFER 	\
> >>>>	_IOW ('#', 0x16, size_t)
> >>>>
> >>>>in kernels 2.6.0 (and 2.4.23?)
> >>>>
> >>>>Does anyone know of a workaround to make this change compatible betwe=
en
> >>>>the two iterations, or if at all?
> >>>
> >>>#undef _IOW then include either the 2.4.x definition of _IOW and
> >>>the 2.4.x definition of VIDEO1394_TALK_QUEUE_BUFFER, or include
> >>>the 2.6.x definition of _IOW and the 2.6.x definition of
> >>>VIDEO1394_TALK_QUEUE_BUFFER.
> >>
> >>This does not work. As I dig into this deeper and understand the
> >>problem, I understand now the macros compute a numeric identifier for
> >>the ioctl call. So, basically, the numeric id has changed between
> >>versions and I am screwed
> >=20
> >=20
> > Umm, nope.  The numeric id for VIDEO1394_TALK_QUEUE_BUFFER is
> > constant in both cases.  The only thing that has changed is the
> > wrapper macros, which in 2.6.x add additional sanity checks for
> > ensuring you are passing in the right sort of stuff.
> >=20
> > Please do spend a moment and carefully unwind the macros for
> > yourself if you don't believe me.
> >=20
> > Or look at the asm.
>=20
> Yeah, and the size_t that's there in 2.6 yields the same IOCTL value as t=
he
>=20
> #define VIDEO1394_TALK_QUEUE_BUFFER 	\
> 	_IOW ('#', 0x16, sizeof (struct video1394_wait) + \
> 		sizeof (struct video1394_queue_variable))
>=20
> version, since sizeof(size_t) =3D=3D sizeof(sizeof(struct {...})).  But i=
f=20
> you're concerned about binary compatibility, the other IOCTL changes=20
> will give a new IOCTL numbers, and thus break binary compatibility.

I understand sizeof(sizeof+sizeof) =3D=3D sizeof(size_t).
But what other IOCTL changes are you referring to?
Everything else is working okay (video1394 reception, dv1394) except
this.

I tried what Erik described:

extern unsigned int __invalid_size_argument_for_IOC;
#ifndef _IOC_TYPECHECK
#define _IOC_TYPECHECK(t) \
        ((sizeof(t) =3D=3D sizeof(t[1]) && \
          sizeof(t) < (1 << _IOC_SIZEBITS)) ? \
          sizeof(t) : __invalid_size_argument_for_IOC)
#endif
#undef _IOW
#define _IOW(type,nr,size) _IOC(_IOC_WRITE,(type),(nr),(_IOC_TYPECHECK(size=
)))

followed by the 2.6.0 definition of VIDEO1394_TALK_QUEUE_BUFFER, and it
does not work.





