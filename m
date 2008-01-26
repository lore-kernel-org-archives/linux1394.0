From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [RFC PATCH] Use device-provided orb timeout for login attempts
Date: Fri, 25 Jan 2008 23:44:48 -0500
References: <200801251319.50596.jwilson@redhat.com>
	<200801251340.29581.jwilson@redhat.com>
	<479A6111.6020907@s5r6.in-berlin.de>
In-Reply-To: <479A6111.6020907@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200801252344.49138.jwilson@redhat.com>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Friday 25 January 2008 05:22:09 pm Stefan Richter wrote:
> If you don't use orb_size, omit it.

Done.

> Maybe we should standardize on "unsigned int" all over fw-sbp2.c.  With
> a separate patch though.

Sounds like a plan.


> Why not move the bounds checking and limiting into sbp2_scan_unit_dir()?

Done.

> Maybe we don't need to print the original and chosen value though. =A0If
> we are really interested in it, we could ask a reporter for the
> config_rom file from sysfs.
>
> On the other hand, mentioning fw_device.bus_id in the message might be
> handy.
[...]
> Perhaps only if the ROM's value was bigger than what we chose though.
> If the target says 3s and we choose 5s, then that's not so interesting.

I went with only printing anything if we're lowering the value and added th=
e=20
fw_device.bus_id, but kept both the values in. Not much overhead to leaving=
=20
it in there, and then we'll have the value right off the bat, no need to ha=
ve=20
people poke around to find the config rom.

--=20
Jarod Wilson
jwilson@redhat.com



