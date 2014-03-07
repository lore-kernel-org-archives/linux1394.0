Date: Fri, 7 Mar 2014 17:15:57 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Race condition between fw_device_init/fw_device_shutdown
Message-ID: <20140307171557.21c37b1c@stein>
In-Reply-To: <5319D842.2010409@hurleysoftware.com>
References: <c664e63df60d2716b9757f6c771865e6@gatzka.org>
	<5311F319.5000009@hurleysoftware.com>
	<bd127a635afc3fcbfeb9eb8281c4c21e@gatzka.org>
	<20140305222625.1ca0469d@stein>
	<5319D842.2010409@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 07 Peter Hurley wrote:
> On 03/05/2014 04:26 PM, Stefan Richter wrote:
> > On Mar 05 Stephan Gatzka wrote:
> >>
> >>> I'm sorry to say this is a small fraction of the number of problems
> >>> with device work.
> >>>
> >> ...
> >>
> >> Understood. And I'm absolutely willing to help to sort this out.
> >> But ATM I don't know how to approach this.
> >
> > Perhaps we attempt to solve this small fraction=C2=B9 first, and look a=
t the
> > rest=C2=B2 later.  Maybe I will find some spare time for this at the we=
ekend.
> >
> > --------
> > =C2=B9) the observed problem
> > =C2=B2) the presumed problems
>=20
> The observed problem is that multiple devices in the RUNNING state exist
> for the same firewire node. I doubt that the single race condition
> identified is the only way to produce the observed problem.
>=20
> The only way to eliminate race conditions is by reasoning the possibiliti=
es
> and designing away the races. Most race conditions will never be "observe=
d"
> even if they're happening frequently.

I haven't started to think about the issue myself yet.  Neither have I
re-read the thread in its entirety.

Looking back at my lookup_existing_device() code, two bugs of this code
appear obvious in hindsight:

 1. In order to prevent >1 children of card.device with the same GUID, we
    should discard the new device always regardless of the current state
    of the existing device.  It seems Stephan already stated as much.

    (What to do with the existing card.device child is then another
    question.  Basically:  Update it, unless it is already in the current
    generation.)

 2. In order to prevent >1 children of card.device with the same GUID, the
    GUID comparison against existing children and the adding of new
    children must happen atomically.  I.e.:

	/* global_lock: a card-global or firewire_core-global lock */
	lock(&global_lock);

	old_device_with_same_guid =3D device_find_child(card->device,
					new_device, compare_guids);
	if (old_device_with_same_guid) {
		discard(new_device);
		goto_out;
	}

	initialize(new_device);
	device_add(&new_device.device);
    out:
	unlock(&global_lock);

If both conditions are met, there can never be more than one fw_device
instance with same GUID becoming visible outside of core_device.c.

In addition, the shutdown/ deregistration of a device needs to be
serialized against the compare--add section as well.  Otherwise the
old_device_with_same_guid could be removed while we still need it.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D=3D- --=3D=3D --=3D=3D=3D
http://arcgraph.de/sr/



