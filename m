From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: rawiso update & documentation
Message-ID: <000c01c27ee0$4caf0db0$b50aa8c0@mknecht>
MIME-Version: 1.0
In-Reply-To: <1035847987.729.56.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 16:21:03 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Dan Dennedy' <dan@dennedy.org>, 'Dan Maas' <dmaas@maasdigital.com>
Cc: 'Travis Griggs' <tgriggs@keyww.com>, 'linux1394-devel' <linux1394-devel@lists.sourceforge.net>

Hi,
   Dan has it almost completely correct, and is completely correct for the
case of the most common OHCI controllers that most of us use. If the 1394
connectors all come from the same 3-port Phy, then there is only one 'port',
but three 1394 connectors.

   In this case, the 3-port Phy does hardwire each of it's 'ports' to a
different internal number for the sake of deciding what order to do things.
This sort of thing is supposed to be 100% to the end user, even at the level
of your drivers and what not, but does show up in the Phy register map when
you want to look at the state of a port. Generally speaking, don't worry
about that level of stuff in 1394.

   The only thing I'll point out is there are actually host adapters (I.e. -
PCI cards) out there with more than one Phy and link on them, so in those
cases the host adapter has multiple ports. They are most likely on separate
1394 buses, but the two could be placed on the same bus, in which case the
Host adapter would use more than one Phy ID. This is very common in the case
of bus snoopers that also generate traffic. One Link runs packet protocols
which the second snoops. The point is, you can't really tell by just looking
at the connectors... ;-)

Cheers,
Mark

-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Dan
Dennedy
Sent: Monday, October 28, 2002 3:33 PM
To: Dan Maas
Cc: Travis Griggs; linux1394-devel
Subject: Re: rawiso update & documentation


On Mon, 2002-10-28 at 17:17, Dan Maas wrote:
> > 3) This is a very naive question. And it may just invalidate the only
> > dumb question is the unasked one... but i gotta know. These cards I'm
> > using have three physical connectors. From an API point of view, do
> > these map to ports? Are the port numbers dynamic or hard coded to their
> > position? Just trying to figure out how to associate the API with what
> > the actual interface the card presents is.
>
> I *think* all ports are identical from libraw's point of view, since
> they are all on the same bus. Multiple ports would be for choosing
> between more than one 1394 card. (maybe a libraw expert can explain...)
>
Heh, this can get really confusing. You can basically think of a host
adapter with multiple physical connectors as having a builtin hub.
Please do not refer to them as ports. In IEEE 1394 terms, and so with
libraw1394, a port refers to an individual host adapter. You might be
inclined to call them "plugs," but once again there is a conflict. Spec.
IEC 61883 defines plugs as register addresses for managing isochronous
interconnections (see libavc1394/libplug1394). Therefore, I sometimes
refer to the physical connector as a "jack."





-------------------------------------------------------
This sf.net email is sponsored by:ThinkGeek
Welcome to geek heaven.
http://thinkgeek.com/sf
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel





