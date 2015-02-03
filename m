Date: Tue, 3 Feb 2015 22:22:26 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] staging/fwserial: use correct vendor/version IDs
Message-ID: <20150203222226.7f0e8446@kant>
In-Reply-To: <54D0D46E.2040907@hurleysoftware.com>
References: <54C940E0.5090906@ladisch.de> <54C9418F.1050600@ladisch.de>
	<54CFF560.300@hurleysoftware.com> <20150203094425.2def7f79@kant>
	<54D0D46E.2040907@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: devel@driverdev.osuosl.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Feb 03 Peter Hurley wrote:
> On 02/03/2015 03:44 AM, Stefan Richter wrote:
> > On Feb 02 Peter Hurley wrote:
[...]
> >> The problem is a host with the old OUIs will not recognize a remote
> >> unit with the new OUIs, and vice versa.
> >>
> >> Even though the new ids could be added to the unit driver's id_table,
> >> (which would let hosts with the new OUI connect to either OUI remote),
> >> it wouldn't let 3.19- hosts connect to 3.20+ hosts.
> >=20
> > Actually there are no 3.19- hosts that speak fwserial; there are only
> > staging hosts that do so.  So, with this patch added, certain staging
> > hosts would become unable to talk with certain other staging hosts (and
> > with future Linux hosts, once fwserial gets merged upstream).
>=20
> The breakage seems gratuitous especially considering the existing OUI
> has been in use for a decade.

This ID has never been in use to identify the specifier of a unit
architecture though, nor has it been used otherwise in any protocol.
And the way how the ID /was/ used doesn't make it an OUI.

[Since 7.5 years ago the new firewire-core puts a fixed, unregistered
value into the config ROM's root dir's vendor ID leaf, whereas until
4 years ago ieee1394 has been copying the upper 24 bits of the node's
EUI-64 there.  Years counted according to mainline Linux releases.
As another historical note, 7.5 years ago the occupied OUI space consisted
of 10456 IDs from 0=E2=80=A6acde48, now it is 19896 IDs from 0=E2=80=A6fcff=
aa.]

> > Both fwserial-the-implementation and fwserial-the-protocol are your own,
> > and as yet unmerged.
>=20
> I've been waiting for you to work through the patch backlog from Feb and
> Mar of last year before sending you more patches to merge fwserial.

If there is one or another patch among them which directly blocks your
work on fwserial, ping me so that I can reconsider priorities.  Though if
you were just expressing dissatisfaction with the subsystem's maintenance
progress, well, then that's noted and quite agreed.

> >  (In addition, there does not yet exist a second
> > implementation, AFAIK.)  So I'd say there is still opportunity to impro=
ve
> > the protocol even in incompatible ways if justified.  Switching to
> > valid identifiers may very well be such a justifiable change.
>=20
> I would appreciate you sharing any suggestions for improving the protocol.
>=20
> While I concede the protocol is not perfect, I'm struggling to see how
> changing the OUI improves it.

The difference of course is nothing more than that the interoperability of
the specifier_ID:software_version tuple either depends on made-up IDs, or
on IDs whose uniqueness is based on a proper chain of registrations.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D=3D=3D --=3D- ---=3D=3D
http://arcgraph.de/sr/



