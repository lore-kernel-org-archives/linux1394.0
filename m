Reply-To: <rishi@pmsvic.com>
From: "Rishi Viner" <rishiviner@pavement.com.au>
Subject: Re: Iso Bandwidth Management and Exterally Triggered Cameras
Message-ID: <000f01c3a8a1$233283e0$0200a8c0@FujitsuLaptop>
MIME-Version: 1.0
In-Reply-To: <E1AJR1q-0001cx-00@sc8-sf-list2.sourceforge.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 11 14:15:06 2003
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Irv,

> From: Irv Elshoff <Irv.Elshoff@wldelft.nl>
> To: T.Evers@gom.com, linux1394 devel=20
> <linux1394-devel@lists.sourceforge.net>
> CC: Dan Dennedy <dan@dennedy.org>
> Subject: Re: Iso Bandwidth Management and Exterally Triggered Cameras
>=20
> >imho this is also recomended in
> >the sony manual, at least with basler this is the way to go
> >
> I have no idea what "basler" means.
>=20

Basler make DCAMs that might be very useful for what you are trying to do.
(Not much use to find out now if you already have your cameras though...)
http://www.baslerweb.com/indices/bereich_en_166.php

We are reasonably successfully using 5 Basler cameras on external trigger
(A300 series cameras). We moderate the packet size to manage the overall
bandwidth usage and just make sure we have finished downloading one frame
before we trigger the next. We have started using some Sony cameras
(DFW-SX900 I think) due to their inbuilt aperture control, but have found
these MUCH more bandwidth hungry due to their setup limitations. (Don't know
many details, I'm not the programmer).=20

In our application, with the Basler cameras we can run 3 to 4 Basler cameras
off one 1394 card (S400), but using the Sony cameras we need to allow one
card per camera (collecting same overall frame rate). We can run 4 Sony
cameras on one machine, but it means installing 4 1394 cards... My
understanding is that the Sony cameras have a fixed output data rate
depending on the frame rate requested and so there is no way around this. We
have tried running the Sony cameras through an S800 1394 card so that we
could hopefully run two cameras off one card, but could not get the Sony
cameras to work with any S800 hardware in any way.

I hope this is useful to you. Regards,

Rishi Viner
Pavement Management Services
Australia
=20
www.pavement.com.au




