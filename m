MIME-Version: 1.0
In-Reply-To: <4A15AEE5.7080401@s5r6.in-berlin.de>
References: <tkrat.d86e749d664670a9@s5r6.in-berlin.de>
	<ac3eb2510905211001m77eda9e4gb73001d504fd5376@mail.gmail.com> 
	<4A159899.20506@s5r6.in-berlin.de>
	<ac3eb2510905211135k17310fc2r75130c98f56c6586@mail.gmail.com> 
	<4A15AEE5.7080401@s5r6.in-berlin.de>
From: Kay Sievers <kay.sievers@vrfy.org>
Date: Thu, 21 May 2009 22:00:43 +0200
Message-ID: <ac3eb2510905211300l9ec7057qf6e8465a8dc8c988@mail.gmail.com>
Subject: Re: [PATCH udev] rules: set group ownership of new firewire driver 
	device files
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-hotplug@vger.kernel.org

On Thu, May 21, 2009 at 21:43, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:

> If there is no child at all, no problem, then the device won't be
> interesting to typical application software anyway.
>
> In many cases, there will be just one child, named like the parent with .0
> appended.
>
> However, we also need to cover the case that there is more than one child.
> =C2=A0Then the attributes of all children need to be evaluated.

We could make something like:
  ATTR{$kernel.*/specifier_id}=3D=3D"0x00a02d"
working.

> BTW, the possible (but luckily highly improbable) case of devices with
> several units of different type poses the question which policy to follow:
> =C2=A0Paranoid =3D deny access unless all units are of a known good type?=
 =C2=A0Or
> comfortable =3D grant access if at least one unit is of known good type? =
=C2=A0(My
> PROGRAM based patch actually implements the comfortable policy, in case t=
hat
> wasn't obvious.) =C2=A0The paranoid case may have the serious drawback th=
at
> unknown types would prevent access to known types even if the unknown ones
> are actually harmless to expose.

Yeah, the "comfortable" sounds fine and most useful as a default to me.

> If we keep it that way that udev has to look at children attributes (if t=
his
> is feasible at all), then the policy for this mixed type case would remain
> entirely in userspace. =C2=A0But if we go the route of the 1st variant, i=
.e. copy
> children properties into parent's attributes, then we need to be either v=
ery
> careful to solve it without hard-wiring policy into the kernel, or end up
> with a bias of the kernel part towards one or the other policy.

For USB, we read the raw "descriptor", find all possible interfaces,
get class/subclass/protocol byte values from it, remove the
duplicates, and add the values to colon enclosed strings:

  $ /lib/udev/usb_id -x /bus/usb/devices/2-1.1.2 | grep INTER
  ID_USB_INTERFACES=3D:030101:030000:

That way we can easily match on "*:030101:*". Maybe that's an option,
if such information is available at the fw_device, at the time it is
created. That would be the simplest solution for userspace.

Thanks,
Kay



