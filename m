Message-ID: <d120d5000703270752l4e42fc74k98f92083281e594a@mail.gmail.com>
Date: Tue, 27 Mar 2007 10:52:59 -0400
From: "Dmitry Torokhov" <dmitry.torokhov@gmail.com>
Subject: Re: [PATCH] firewire: Don't use device_type 'attrs' attribute list
	field.
In-Reply-To: <1174985898.5023.23.camel@lov.localdomain>
MIME-Version: 1.0
References: <11749505221030-git-send-email-krh@redhat.com>
	<1174985898.5023.23.camel@lov.localdomain>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kay Sievers <kay.sievers@vrfy.org>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, Greg KH <greg@kroah.com>, Andrew Morton <akpm@linux-foundation.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On 3/27/07, Kay Sievers <kay.sievers@vrfy.org> wrote:
> On Mon, 2007-03-26 at 19:08 -0400, Kristian H=F8gsberg wrote:
>
> > Gah, arrays of groups of arrays of pointers to attributes.  That's just=
 too
> > awkward, and besides, what I really would like to see in the device mod=
el
> > is some way to conditionally add attributes.  In the firewire case, a
> > firewire unit (roughly the same as a USB interface), exposes a subset of
> > attributes from a fixed list.  The subset is different from device to
> > device depending on how the vendor implemented it.
>
> Can't you group your unit-specific attributes to a few groups, and add
> the groups depending on the type of device?
>
> Right, implementing this open-coded object-model is pretty ugly
> sometimes, but I wouldn't call it awkward. It seems to make sense for
> other subsystems to have the structure like that. "input" wants to add
> groups of attributes to the device depending on the device capabilities.
>

No, there is no dependance. The list of attributes in core input
devices in static, it is just historically it is split in several
groups (id, capabilities, etc). Unfortunatley I have to use
device_type because it was decided that it is better to mix
heterogeneous objects into a single class instead of having deep class
trees.

--=20
Dmitry



