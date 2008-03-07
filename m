From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH 1/2 update 2] firewire: fw-sbp2: set
	=?iso-8859-1?q?single-phase=09retry=5Flimit?=
Date: Fri, 7 Mar 2008 11:09:06 -0500
References: <200803060015.40357.jwilson@redhat.com>
	<200803070143.01889.jwilson@redhat.com>
	<47D119B1.2010506@s5r6.in-berlin.de>
In-Reply-To: <47D119B1.2010506@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200803071109.06549.jwilson@redhat.com>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Friday 07 March 2008 05:32:17 am you wrote:
> Jarod saw the following happen with his PL3507 device:
> =A0 - The PC's controller replied with an ack_busy_X in the middle of a
> =A0 =A0 series of transactions with data payload.
> =A0 - PL3507 ceased all activity.
> =A0 - After SCSI request timeout, fw-sbp2 writes the fetch agent reset.
> =A0 - PL3507 is still stuck despite the fetch agent reset.
>
> So, there are two things which... impact the user experience: =A0PL3507
> does not not do outbound transaction retries per default, and PL3507 is
> not reacting on fetch agent reset under some conditions.
[...]
> We should attempt to eventually also solve the second issue. =A0I have one
> PL3507 device too and could try to recreate a situation where the driver
> needs to reset the fetch agent but the PL3507 doesn't react on it,
> sometime.

Should be easy enough to reproduce, even after this patch, by simply=20
overwriting 0xfffff0000210 with 0x0 again after initialization and copying =
a=20
bunch of data off the device behind the bridge. I'll have to double-check=20
that I can still reproduce this with an optical drive swapped into this cas=
e=20
(which I did last night for fun)...

FWIW, when the bridge stalled out and the fetch agent reset came in, the=20
activity light on this case went solid orange. Its normally green when idle=
,=20
flashes orange when I/O is going on.

--=20
Jarod Wilson
jwilson@redhat.com



