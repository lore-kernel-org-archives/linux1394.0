Subject: RE: Minimize the latancy of DVTS
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1045877830.1255.15.camel@Godzilla>
References: <OF22EAE03D.3943990E-ONC1256CD5.000302B1@guardianit.se>
	 <1045877830.1255.15.camel@Godzilla>
Message-Id: <1045932756.7852.278.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 22 09:06:03 2003
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <markknecht@attbi.com>
Cc: Mathias Sundman <Mathias.Sundman@sungard.se>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-02-21 at 20:37, Mark Knecht wrote:
> On Fri, 2003-02-21 at 16:55, Mathias Sundman wrote:
> >=20
> > Thanks for your comment.
> >=20
> > I think this is the cause of the problem I=B4m seeing. Do you know if
> > diffrent manufactures use more or less exact crystals? Now I=B4m using
> > the cheapest IEEE1394 adapter I could find. Do you think a "better"
> > card would use a more exact crystal?
> >=20
> > /Mathias
>=20
> Mathias,
>    Hi. When you purchase these crystals, you are given choices like +/-
> 50ppm, +/- 100 ppm, etc., but still, there is no physical way (I'm
> speaking about the physics of making the crystals) that you can actually
> get a bunch of crystals in a large manufacturing lot to all be the same.
> These crystals are trimmed with lasers and actually vibrate at this
> frequency set by their size, among other things, so there is just no way
> they can all be the same.
>=20
>    Logically speaking, _any_ protocol that is supposed to send real-time
> data, or continuous data streams, across the 1394 bus, needs to be able
> to survive this sort of problem. Although it's not this bad, it's like
> one side can run at 7999 cycles per second, while the other side can run
> at 8001 cycles per second.=20
>=20
>    I believe that 61883 attempts to get around this by doing two things:
>=20
> 1) placing a time stamp in each packet indicating to the receiver when
> the packet is supposed to be used.
>=20
> 2) Transmitting these packets well ahead of time, so that they get there
> and can be used

I confirm that this is exactly what 61883 does for jitter control.






