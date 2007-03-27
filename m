Subject: Re: [PATCH] firewire: Don't use device_type 'attrs' attribute list
	field.
From: Kay Sievers <kay.sievers@vrfy.org>
In-Reply-To: <11749505221030-git-send-email-krh@redhat.com>
References: <11749505221030-git-send-email-krh@redhat.com>
Date: Tue, 27 Mar 2007 10:58:18 +0200
Message-Id: <1174985898.5023.23.camel@lov.localdomain>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@redhat.com>
Cc: Greg KH <greg@kroah.com>, Andrew Morton <akpm@linux-foundation.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2007-03-26 at 19:08 -0400, Kristian H=C3=B8gsberg wrote:

> Gah, arrays of groups of arrays of pointers to attributes.  That's just t=
oo
> awkward, and besides, what I really would like to see in the device model
> is some way to conditionally add attributes.  In the firewire case, a
> firewire unit (roughly the same as a USB interface), exposes a subset of
> attributes from a fixed list.  The subset is different from device to
> device depending on how the vendor implemented it.

Can't you group your unit-specific attributes to a few groups, and add
the groups depending on the type of device?

Right, implementing this open-coded object-model is pretty ugly
sometimes, but I wouldn't call it awkward. It seems to make sense for
other subsystems to have the structure like that. "input" wants to add
groups of attributes to the device depending on the device capabilities.

You collect all possible attributes in groups, and add the matching ones
to the array, to be created at device registration:
  food {
    .name =3D NULL,
    price,
    weight,
  }

  butter {
    .name =3D NULL
    fat,
    salted,
  }=20=20=20=20

  apple {
    .name =3D NULL
    color,
    packaging,
  }

  production {
    .name =3D "production"
    origin,
    bestbefore,
  }

For the "apple", you would add "food" and "apple", and if you add
"production", it will create a subdir for you with the attributes in
there.

I don't really see how the driver core can help you adding
device-specific attributes, only the driver itself knows what to do
here. The core will do the automatic cleanup and the error handling for
you.
If you think, that can be done in a better way, please let us and
especially the input maintainer know, as we can change that easily
before it gets into 2.6.21.

Thanks,
Kay




