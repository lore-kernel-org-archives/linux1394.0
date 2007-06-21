Date: Thu, 21 Jun 2007 16:00:04 -0700
From: Randy Dunlap <rdunlap@xenotime.net>
Subject: Re: [PATCH] Document userspace ioctl interface.
Message-Id: <20070621160004.307a18b4.rdunlap@xenotime.net>
In-Reply-To: <467AF8C2.80709@s5r6.in-berlin.de>
References: <11823040211710-git-send-email-krh@redhat.com>
	<467AF8C2.80709@s5r6.in-berlin.de>
Mime-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@redhat.com>, Randy Dunlap <rdunlap@xenotime.net>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Fri, 22 Jun 2007 00:16:34 +0200 Stefan Richter wrote:

> Kristian H=F8gsberg wrote:
> > --- a/include/linux/firewire-cdev.h
> > +++ b/include/linux/firewire-cdev.h
> > @@ -40,43 +40,74 @@ struct fw_cdev_event_common {
> >  	__u32 type;
> >  };
>=20
> I've got a few suggestions, see below.
>=20
> I'll also follow up with a reformat of the comments in kerneldoc format,
> for you to tell whether we should go with that.  At some point we could
> add an SGML template for Juju with chapters about userspace API and
> kernel driver API.

Thanks for doing that.

> A number of data fields (e.g. node IDs, ROM key...) don't use all 32
> bits of their respective struct members.  I suppose they sit in the
> least significant bytes of the __u32 members, and these are CPU endian.
>  Is there need to document this?

I wouldn't think so.

...


> >  struct fw_cdev_add_descriptor {
> > -	__u32 immediate;
> > -	__u32 key;
> > -	__u64 data;
> > -	__u32 length;
> > -	__u32 handle;
> > +	__u32 immediate;	/* Immediate key inserted before pointer */
> > +	__u32 key;		/* Upper 8 bits of root directory pointer */
>=20
> Is this 0xKK00 0000 or 0x0000 00KK ?  In the latter case,
> "Upper 8 bits of root directory pointer; may be 0...255"

or in the former case, it needs to be made very clear and
explicit.

---
~Randy
*** Remember to use Documentation/SubmitChecklist when testing your code ***



