Subject: Re: libiec61883 amdtp
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <419E7232.90406@bitplanet.net>
References: <1100757159.27153.16.camel@kino.dennedy.org>
	 <419E7232.90406@bitplanet.net>
Message-Id: <1100917567.28113.15.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 19 18:29:32 2004
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: Hugo Villeneuve <hugo@hugovil.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2004-11-19 at 17:22 -0500, Kristian H=F8gsberg wrote:
> Dan Dennedy wrote:
> > Well, I just put finishing touches on libraw1394 - just updated iso
> > examples to new API - will release in a few days.=20
> >=20
> > Now, I was reviewing libiec61883, and amdtp is using the old raw1394 iso
> > API for reception, and I am deprecating it. So, I started to look into
> > converting it, but there are a few modes in the new API. One is a
> > special multi-iso-channel reception on a single handle and uses
> > bufferfill mode. However, due to a channel field in the amdtp handle, it
> > looks like the iec API is not well suited to this. Is it not common to
> > have multiple audio streams running?
>=20
> I'm not sure what the problem you're describing is?  The dv handle also=20
> has a channel field.  Anyway, it's quite normal to have a number of=20
> audio streams active on different isochronous channels simultaneously.

I was not really pointing a problem so much pondering options and what
makes must sense. I guess just ignore this part of discussion :-).
Multiple handles are required for dealing with multiple iso channels
throughout libiec61883 as a consistent rule. It is rare to use multiple
DV or MPEG channels; I was basically just wondering if it is more common
in amdtp that we should make it more convenient and leverage perhaps
better efficiency of the special rawiso multichannel reception mode.

> > Outside of multichannel, we can use packet-per-buffer or bufferfill.
> > Whether multichannel or not, bufferfill mode in rawiso is limited to max
> > packet size of 2048. With amdtp, will there be a packet size over 2048?
>=20
> In principle you can have arbitrary large audio packets (just add as=20
> many audio channels as you want), but 2048 seems like a reasonable limit.
>=20
> > Regardless of special multichannel reception above, it is still possible
> > to receive multiple channels using multiple handles in the app. Probably
> > for audio data, bufferfill makes sense because speed is regulated by
> > packet size and not by interleaving empty packets, right?
>=20
> You can do both, but I believe it's more common to use empty packets.

Hmm.. so packet-per-buffer seems more appropriate then? It seems a more
appropriate mode for variable packet sized streams.=20





