From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH] firewire: some more giving-up-on-config-rom diagnosis
Date: Wed, 12 Mar 2008 11:01:49 -0400
References: <tkrat.a5a0e98a441b28ff@s5r6.in-berlin.de>
	<200803101538.24711.jwilson@redhat.com>
In-Reply-To: <200803101538.24711.jwilson@redhat.com>
MIME-Version: 1.0
Message-Id: <200803121101.49459.jwilson@redhat.com>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>

On Monday 10 March 2008 03:38:24 pm Jarod Wilson wrote:
> On Saturday 08 March 2008 01:25:03 pm Stefan Richter wrote:
> > -=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0f=
w_notify("giving up on config rom for node id
> > %x\n", -=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 =A0device->node_id);
> > +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0f=
w_notify("giving up on config ROM for node id %x
> > " +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0 =A0"(returned %d)\n", device->node_id,
> > err);
>
> I'd suggest "(returned 0x%x)" here instead, so one doesn't have to do any
> base 10 to hex conversions to line up the return values with rcodes in the
> specs/drivers.

...which would be bad if the return value were negative. Locally, to preven=
t=20
myself from making stupid conversion mistakes, I checked for a >=3D 0 retur=
n=20
value and printed 0x%x in that case, %d if < 0. A bit messier, but less=20
error-prone for me.

--=20
Jarod Wilson
jwilson@redhat.com



