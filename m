Subject: Re: [PATCH] firewire: Don't use device_type 'attrs' attribute list
	field.
From: Kay Sievers <kay.sievers@vrfy.org>
In-Reply-To: <59ad55d30703270736k66d31bf7tc4385ad9dd9d511d@mail.gmail.com>
References: <11749505221030-git-send-email-krh@redhat.com>
	<1174985898.5023.23.camel@lov.localdomain>
	<59ad55d30703270736k66d31bf7tc4385ad9dd9d511d@mail.gmail.com>
Date: Tue, 27 Mar 2007 17:03:33 +0200
Message-Id: <1175007813.5023.76.camel@lov.localdomain>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@redhat.com>, Greg KH <greg@kroah.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2007-03-27 at 09:36 -0500, Kristian H=C3=B8gsberg wrote:

> Here's what I'm using in the firewire subsystem.  I call the .show
> attribute before adding the attribute and only if it returns >=3D 0 do I
> add the attribute.  Calling show has to be well defined at this point,
> of course, and I'm using a throw-away page to let the .show callback
> scribble in, When I'm removing the attributes, I just call
> device_remove_attribute unconditionally, since removing a non-existing
> attribute is harmless.
>=20
> I don't know if it's generally useful, but it works well for me and
> prevents my sysfs code from blowing up in a heap of nitty-gritty
> if-statements and preprocesser hacks.

This creates the attributes after the device-registration, right? So
userspace will not see these attributes at event time, unless it spins
until they _may_ show up?

Thanks,
Kay




