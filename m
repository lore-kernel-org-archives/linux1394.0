Message-ID: <3F79BA9A.1000206@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Incremental Bus Scan
References: <3F7765DB.1010801@bitplanet.net>	 <1064798102.3556.123.camel@dell>  <3F788732.8090707@bitplanet.net>	 <1064868442.6656.265.camel@stevek.sncorp.intranet.com>	 <3F78B162.7030200@bitplanet.net> <1064883610.6656.459.camel@stevek.sncorp.intranet.com>
In-Reply-To: <1064883610.6656.459.camel@stevek.sncorp.intranet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 30 10:18:10 2003
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Steve Kinneberg wrote:
> On Mon, 2003-09-29 at 15:25, Kristian H=C3=B8gsberg wrote:
>=20
> > If two nodes issue a bus reset simultanously, they will both set the=20
> > initiator bit in their self ID packets - but that is the easy case, we=
=20
> > just read the config rom from both.  The tricky part is when the bus=20
> > resets do not happen simultaneously, but close enough that the self IDs=
=20
> > from the previous reset get overwritten by the self IDs from the next=20
> > reset before software gets a chance to look at them.  Fortunately this=
=20
> > can be detected by a jump in the self ID generation count written by th=
e=20
> > OHCI controller.  In this case we schedule all node for a config rom=20
> > re-read, as catch-all mechanism.
>=20
> I've been digging around the 1394 spec to try and understand the bus
> reset mechanism better.  It looks like the only case that can't be
> detected is if a bus reset occurs during the tree-id process.  The
> tree-id process occurs after the bus reset signals are sent and before
> the self-id packets are sent.  However, this is only a problem if the
> initiated_reset bit from the previous bus reset is cleared by the new
> bus reset.

I wasn't sure about this either...  I'll see if I can find the relevant=20
bits in the standard.  Even if the initiated_reset bit is cleared by the=20
  next reset, it wouldn't matter, as long as the link just gets the bus=20
reset indication and increments its generation count.

So, I'm basing the algorithm on this assumption: when two nodes initiate=20
a bus reset simultanously, your either get exactly one bus reset=20
indication and two self IDs with the initiated_reset bit set, or you get=20
two bus reset indications, and both will be registered by the link.=20
I'll have to check this.

 From a practical point of view: have you tried using a bus analyzer to=20
see what actually happens when you power the boards up simultanously? Do=20
you get two complete resets, only one with two initiators, or some thing=20
in between, like a bus reset where the self ID phase is interrupted by a=20
new bus reset?

> > Another situation the algorithm must handle is when the link-on bit=20
> > transitions from 0 to 1 for a node.  In this case we should of course=20
> > schedule the node for a config rom probe, as if it just had been plugge=
d=20
> > into the bus.
>=20
> You might want to consider a delayed config rom probe in this case.  I
> expect that some devices will change their config roms around and issue
> a bus reset after the upper layers are powered on with the link-on
> packet.

Are you referring to the situation where we send a link_on packet=20
(assuming we do power-management) to a node?  You're right in that=20
situation we should schedule a delayed probe, unless the node itself=20
initiates a bus reset.

However, I was thinking about the situation where a remote node powers=20
up and initially doesn't have the link_on bit set in the self ID it=20
sends out in the first reset.  When the software boots it enables the=20
link and initiates a bus reset, and the second self ID it sends has the=20
link_on bit set.  When the bus scan algorithm sees this it should=20
schedule a probe for the node.

By the way, I'm Cc'ing this back to the list, I guess you forgot to=20
follow-up.

kristian




