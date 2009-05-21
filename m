MIME-Version: 1.0
In-Reply-To: <4A159899.20506@s5r6.in-berlin.de>
References: <tkrat.d86e749d664670a9@s5r6.in-berlin.de>
	<ac3eb2510905211001m77eda9e4gb73001d504fd5376@mail.gmail.com> 
	<4A159899.20506@s5r6.in-berlin.de>
From: Kay Sievers <kay.sievers@vrfy.org>
Date: Thu, 21 May 2009 20:35:43 +0200
Message-ID: <ac3eb2510905211135k17310fc2r75130c98f56c6586@mail.gmail.com>
Subject: Re: [PATCH udev] rules: set group ownership of new firewire driver 
	device files
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-hotplug@vger.kernel.org

On Thu, May 21, 2009 at 20:08, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:

> With some effort, we could add some fw_device attributes which reflect
> fw_unit properties. =C2=A0We would have to encode a little bit of higher-=
level
> knowledge into the fw_device handling part; but why not if it makes life =
for
> userland considerably simpler.

Sounds ok to me, if we will end up with that solution.

>> Or maybe delay all uevents until the childs are all created, and send
>> the events only after that, so the child devices can be seen at the
>> time the event is sent out.

> How would that be done? =C2=A0Like this?
>
> =C2=A0 =C2=A0 =C2=A0 =C2=A0dev_set_uevent_suppress(parent, 1);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0device_add(parent);
>
> =C2=A0 =C2=A0 =C2=A0 =C2=A0for_each_unit(;;)

These unit events need to be suppressed too.

> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0device_add(child);
>
> =C2=A0 =C2=A0 =C2=A0 =C2=A0dev_set_uevent_suppress(parent, 0);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0kobject_uevent(&parent->kobj, KOBJ_ADD);

And send after the device event.

> And then, how would an udev rule look like to match attributes in the
> fw_device's subdirectories instead of direct attributes?
>
> SUBSYSTEM=3D=3D"firewire", \
> =C2=A0 =C2=A0 =C2=A0 =C2=A0ATTR{*/specifier_id}=3D=3D"0x00a02d", \
> =C2=A0 =C2=A0 =C2=A0 =C2=A0ATTR{*/version}=3D=3D"0x00010?", \
> =C2=A0 =C2=A0 =C2=A0 =C2=A0GROUP=3D"video"

This is always numeric, and the unit directory names are not
predictable, right? Then we would need something like the "*/..."
magic to udev.

>> We fixed almost all these know issues in other subsystems now and I
>> would really like to see that solved properly, without chrgrp hacks
>> like in the rules above. It would hit us back badly, when generic
>> infrastructure which will expect proper event timing regarding device
>> properties.
>
> Hmm, or maybe we should associate character device files with the fw_units
> instead? =C2=A0Could break Fedora's userland though. =C2=A0Alas I don't k=
now in detail
> what Fedora does to set ACLs on /dev/fw*.

Maybe it would be nice anyway, if some units-types can be excluded
from access by normal users. Sometimes it would be nice to have
something like this for USB, so we could grant access to the 3G modem
of mobile phone, but not to the firmware update interface :)

> And it would remove the possibility to use the firewire-cdev ABI with nod=
es
> which do not have any unit directories, but this is a rather hypothetical
> case since higher-level IEEE 1394 based protocols are all coupled with un=
it
> directories.

Maybe you can just keep current node at the device for such cases? It
would just not be used in the usual setup.

Thanks,
Kay



