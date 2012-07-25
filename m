From: Peter Hurley <peter@hurleysoftware.com>
Date: Wed, 25 Jul 2012 12:14:04 -0400
Subject: Re: finding guids of local fw devices
Message-ID: <1343232844.2377.26.camel@thor>
References: <500DA367.2050303@redhat.com> <20120724020400.5f026290@stein>
	<500DEE4A.7020804@redhat.com> <500E48CF.70809@bootc.net>
	<500ED9F7.5060109@redhat.com> <500EE095.2020400@bootc.net>
	<500EECD0.6020300@redhat.com> <500F0BFC.3030103@bootc.net>
	<500F38C5.7020104@redhat.com> <20120725082030.4bdb038c@stein>
In-Reply-To: <20120725082030.4bdb038c@stein>
Content-Language: en-US
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Andy Grover <agrover@redhat.com>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, target-devel <target-devel@vger.kernel.org>

On Wed, 2012-07-25 at 02:20 -0400, Stefan Richter wrote:
> d) Adding units on Linux nodes:
>=20
> Yes, firewire-core is implemented such that a driver's (userspace or
> kernel driver's) request to add a logical unit directory to the
> Configuration ROM affects the Configuration ROMs of /all/ logical nodes at
> once.
>=20
> It is merely an implementation limitation which was chosen to keep things
> simple.  The present drivers/firewire/ stack exists in the mainline today
> instead of former Linux's drivers/ieee1394/ stack because it provided a
> fresh start with a much slimmer code base, bringing design fixes as well
> as new features while coming in much less and more modern source code for
> better maintainability.
>=20
> So in short, not offering the ability to add a unit directory only to a
> single local node's Configuration ROM was merely a decision for the
> benefit of slimmer code.
>=20
> If anybody is interested in this missing feature, propose a patch.

This brings up an interesting point: does the present stack provide any
guarantee that the local unit device is probed/created before the
corresponding remote unit device is probed/created?

Take the case where a unit driver on the local node adds a Config ROM
unit directory. Then, at some subsequent bus reset, the remote node
builds the topo tree and creates a unit device for (from its POV) the
remote unit. Is it possible that the local node has not yet built the
topo tree and created the local unit device?

Peter Hurley



