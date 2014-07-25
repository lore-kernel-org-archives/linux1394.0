Date: Sat, 26 Jul 2014 01:08:04 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: VT6315 Initialization
Message-ID: <20140726010804.6d1a9d2c@kant>
In-Reply-To: <20140725145905.GA13582@trinnov.com>
References: <20140725145905.GA13582@trinnov.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Remy Bruno <remy-fw@remy.trinnov.com>
Cc: linux1394-devel@lists.sourceforge.net

On Jul 25 Remy Bruno wrote:
> When it does not work, the kernel quickly says "firewire_core
> 0000:02:00.0: giving up on refresh of device fw1: timeout", and then no
> firewire communication is possible with the device.
[...]
> Also note that we didn't have such a problem with the old
> ieee1394 stack that we were using up to now.

Could it be that the remote node is the culprit?

(a)  The old stack didn't have gap count optimization.=B9
(b)  You noted that you are working with a device with DICE chipset.
(c)  The one device with DICE chipset which I have myself, a Focusrite
Saffire PRO 24, is a pain in the ass when it comes to getting it recognized
after plugin/ switch on.  It's a dog.  Most of the time I just get
"firewire_core 0000:10:00.0: giving up on node ffc0: reading config rom
failed: timeout".  After many unnerving retries, it eventually comes to
life.

This has been going on for a very long time now, and it happens on any
and all FireWire controllers that I have.  I suspected a bad 1394 port on
this device, or some other quirk.  Today, after another boring episode of
this sort, I plugged it out of the card which I happened to use and
plugged into another one at which already an SBP-2 disk was plugged in.
The Saffire came online right away.  (One difference with three nodes
instead of two on the bus is that the gap count is a little bit larger.
Another one is that if the Linux node and the SBP-2 target node are first
alone on the bus, the Linux node already arranges for itself to be root
node, and when the Saffire joined, the Linux node remained root node.)  On
the other hand, this single incidence could just have been a totally
random occurrence.  After all, all the times when I tried to test FFADO's
device aggregation feature using the Saffire and a BeBoB based audio
device joined on the same bus, the Saffire exhibited the same high
likelihood to fail the initial Config ROM read transactions.

I am not sure whether I ever used this Saffire PRO 24 together with the
old ieee1394 kernel driver stack.

--------
=B9) The old stack's smaller set of bus management features had its own
share of incompatibilities with various devices and firmwares though.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D=3D- -=3D=3D=3D =3D=3D-=3D-
http://arcgraph.de/sr/



