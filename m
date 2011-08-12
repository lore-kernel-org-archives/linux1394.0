Date: Fri, 12 Aug 2011 21:43:46 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: core: handle ack_busy when fetching the
	Config ROM
Message-ID: <20110812214346.1d768c57@stein>
In-Reply-To: <2173149.AmF7ZcCkFc@nano>
References: <1397386.z0JjEZQvmx@nano> <20110804232458.1fccc379@stein>
	<20110807152018.44efbff0@stein> <2173149.AmF7ZcCkFc@nano>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?UmVuw6k=?= Fritz <rene@colorcube.de>
Cc: tps <tps@netmaster.dk>, linux1394-devel@lists.sourceforge.net

On Aug 12 Ren=C3=A9 Fritz wrote:
> I managed to build a kernel with your patch.
>=20
> Indeed the fw1 node is created now.
>=20
> [  137.536407] firewire_core: phy config: card 0, new root=3Dffc1, gap_co=
unt=3D5
> [  137.536649] firewire_core: skipped bus generations, destroying all nod=
es
> [  138.030088] firewire_core: giving up on config rom for node id ffc0
> [  138.030140] firewire_core: rediscovered device fw0
> [  138.387360] firewire_core: created device fw1: GUID 08001f0100109e7b, =
S100
>=20
> dvgrab -noavc -card 0
> Capturing worked this way and I didn't notice frame drops in a short test.

Thank you very much for testing this.  Interesting, a Grundig camcorder
that behaves like a Panasonic camcorder of similar age, but shows the OUI
from Sharp Corporation (08001f)...

> Question: Does this have any drawbacks, or can I use this method to captu=
re?

"-card 0" means that dvgrab does not search for camcorder nodes, but
simply picks the FireWire controller with number 0 (the only one if you
don't have two or more OHCI-1394 link layer controllers in the PC) and
assumes that a camcorder is somewhere on that bus.

"-noavc" means that dvgrab does not check the current status of the
camcorder (in play mode, whether tape is rolling or has been stopped; in
camera mode, whether recording or paused) and that it does not attempt to
control the camcorder (start and stop the tape).

So, these are about discovery + status check + control, but not about the
contents of the DV stream.

You can combine these two arguments with several other ones as you like
(e.g. -autosplit and -duration) but not with those that involve AV/C
control (e.g. -interactive or -recordonly).  The dvgrab manual has some
information on this.

> On a short test capturing with with kdenlive (using dvgrab internally) di=
dn't=20
> work (as expected) but pressing the stop button in the gui made the camer=
a=20
> stop playing but nothing else worked. I didn't investigate this more deta=
iled.

It is possible to configure "-noavc -card 0" as extra parameters to pass
to dvgrab.  But this does not work; when I click the 'Connect' button, the
record monitor goes into "Initializing..." state and the 'Record' button
does not appear to result into a recording.  Perhaps kdenlive wants to use
dvgrab in interactive mode.

> Is it right that more work has to be done in userland to fix camera contr=
ol or=20
> can that be done in the module?

One sure way to mitigate or even totally eliminate the problems would be
to change kino, dvgrab, and whatever other application code, to retry
failed read or write requests not immediately but to keep a small pause
between retries, at least after errno=3D=3DEAGAIN failures.

There are some obvious downsides to this approach.  It is the kernel's job
to expose a suitably abstracted and regulated interface to hardware;
handling special quirks of devices is often part of that job.  That's
because copying of quirk handling strategies into each and every
application program does not scale very well.

Besides, while adding such pauses before retry sounds simple to do, it may
actually not be straightforward to implement in some programs. (It was
very easy to implement in firewire-core's device probing routine because
we have an execution context there that allows us to add sleeping pauses
almost arbitrarily.)

Furthermore to consider:  While these kinds of failures were also already
seen with the older kernel drivers (ohci1394 + ieee1394 + raw1394), they
were not as frequent and usually not terminal.  So there must be something
about firewire-ohci + firewire-core that degraded interoperability with
this kind of devices significantly.  We should attempt to find and fix
that or at least to work around that right there in the kernel drivers.

Next I want to try to modify firewire-core such that it prefers a DV
camcorder (or more generally, an S100-alpha node with contender bit and
link-active bit) to be the root node.  The root node controls arbitration
on the bus, so maybe it is easier for these camcorders to participate in
asynchronous transactions if their own PHY is the one that grants bus
ownership. --- Hmm, right now I had one session in which the camcorder
/was/ root node for a mysterious reason but kino could still not probe
it.  This gets my hopes down.

The possible libraw1394 modification which I mentioned in the changelog of
the patch would also help; it would at least remove the need for the
"-card 0" parameter.  Maybe it would also get operation without "-noavc"
going, but this remains to be seen.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D=3D =3D--- -=3D=3D--
http://arcgraph.de/sr/



