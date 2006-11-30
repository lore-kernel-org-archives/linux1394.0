Content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: RE: isochronous receives?
Date: Wed, 29 Nov 2006 17:57:07 -0800
Message-ID: <DD2010E58E069B40886650EE617FCC0CBA8EC9@digeo-mail1.digeo.com>
From: "Keith Curtis" <Keith.Curtis@digeo.com>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Robert Crocombe <rcrocomb@gmail.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>, linux-kernel <linux-kernel@vger.kernel.org>

Hi Robert,

I never resolved the problem. I turned on the excessive debugging output, b=
ut it=20
didn't print out info about receiving packets or interrupts. My test=20
app claimed there were no packets received although the bus analyzer=20
showed lots of packets going by.=20=20

If I can help out, let me know, but I'm not sure where to start at this poi=
nt.

Keith


-----Original Message-----
From: Robert Crocombe [mailto:rcrocomb@gmail.com]
Sent: Tuesday, November 28, 2006 4:59 PM
To: Keith Curtis; linux1394-devel; linux-kernel
Subject: isochronous receives?


Keith, et. al,

I am having problems with isochronous receives, and remembered just as
I was getting ready to dig into the source that there was a message
about this stuff.  Lo and behold your message to linux1394-user from
September 7:

> I'm trying to receive isochronous streams (using libraw1394 1.2.0), and
> I've noticed that if data is transmitted on channel 63, then my app tends
> to work fine. If the stream is on a different channel, then I don't see
> any isochronous packets at all.  I'm using 2.4.29, I've also tried 2.6.15
> with similar results, can't seem to receive channels < 63.

Did you ultimately have any success getting this going?  Funnily
enough, when I tested isochronous stuff in July, I just did iso
transmit since I figured receives *must* be working since everyone has
camcorders and whatnot.  My currently my iso xmit stuff does appear to
be working, but iso receives are not.

I have a Firespy and no reason not to trust it, so I can see the junk
I'm spewing out.  I've tried transmitting on channels 4 and 63 (per
your advice), but neither works for me.  I suppose it could my
stuff... nah.

--=20
Robert Crocombe
rcrocomb@gmail.com




