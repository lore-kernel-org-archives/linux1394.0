Subject: RE: Minimize the latancy of DVTS
From: Mark Knecht <markknecht@attbi.com>
In-Reply-To: <OF22EAE03D.3943990E-ONC1256CD5.000302B1@guardianit.se>
References: <OF22EAE03D.3943990E-ONC1256CD5.000302B1@guardianit.se>
Message-Id: <1045877830.1255.15.camel@Godzilla>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 21 17:38:10 2003
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathias Sundman <Mathias.Sundman@sungard.se>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-02-21 at 16:55, Mathias Sundman wrote:
>=20
> Thanks for your comment.
>=20
> I think this is the cause of the problem I=B4m seeing. Do you know if
> diffrent manufactures use more or less exact crystals? Now I=B4m using
> the cheapest IEEE1394 adapter I could find. Do you think a "better"
> card would use a more exact crystal?
>=20
> /Mathias

Mathias,
   Hi. When you purchase these crystals, you are given choices like +/-
50ppm, +/- 100 ppm, etc., but still, there is no physical way (I'm
speaking about the physics of making the crystals) that you can actually
get a bunch of crystals in a large manufacturing lot to all be the same.
These crystals are trimmed with lasers and actually vibrate at this
frequency set by their size, among other things, so there is just no way
they can all be the same.

   Logically speaking, _any_ protocol that is supposed to send real-time
data, or continuous data streams, across the 1394 bus, needs to be able
to survive this sort of problem. Although it's not this bad, it's like
one side can run at 7999 cycles per second, while the other side can run
at 8001 cycles per second.=20

   I believe that 61883 attempts to get around this by doing two things:

1) placing a time stamp in each packet indicating to the receiver when
the packet is supposed to be used.

2) Transmitting these packets well ahead of time, so that they get there
and can be used

   It occurred to me after I sent the first response that 1394
controllers can get around a bit of this by resetting their internal
cycle counters by using the reception of the Cycle Start packet from the
cycle master and resetting its internal counter with that value. This
may be enough to eliminate, or at least, alleviate the problem. If this
is the case, it would be true for 1394a compatible controllers only. I
remember we added something like this in the 1394a committee meetings,
but I'm at home and don't have the spec with me here.

   Please understand that if you were attempting to run with absolutely
no buffering, then even this would not save you.

   So, I may have led you a bit astray. If so, I apologize.

With best regards,
Mark




