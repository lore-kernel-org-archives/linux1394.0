content-class: urn:content-classes:message
Subject: Digital camera
MIME-Version: 1.0
Message-ID: <5586DDC4D6DEF04CA34515FCDA8B718CCD12@ntexchange.fillfactory.com>
From: "Pieter Willems" <Pieter.Willems@FillFactory.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 29 04:50:07 2003
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

I have kind of a global question for this group. But let me first
explain a bit what I am doing here.

I'm using an embedded linux to control a digital camera that is being
developed. I would like to use the ieee1394 capabilities of linux to
transport the images from the camra to a pc. But it is vital that when I
decide to transport an image, the ENTIRE image is being transmitted (I
can not afford to loose one or more pixels/lines). This kind of
criterium rules out isochronous transfers because there is no way you
are sure all data will be received.
A second criterium is that the speed of transfer should be fast.
The images that the camera takes will be stored in memory of the camera
before they can be transmitted. So here is my question:

I was wondering what kind of transmitting mode I should use. Would it be
smart to use sbp2 and see the camera memory as some kind of disk? Or
what kind of approach do you suggest?

Thanks in advance,

Pieter=20



