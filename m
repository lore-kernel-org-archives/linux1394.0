From: "Matt Pujol" <mattp@lsil.com>
Subject: RE: image capture and hubs
Message-Id: <LCEIIHMNDMMNBIKJGOEKKEICDMAA.matt.pujol@lsil.com>
MIME-Version: 1.0
In-Reply-To: <200306181627.42058.Daniel.A.Christian@NASA.gov>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 18 17:08:41 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel.A.Christian@NASA.gov, linux1394-devel@lists.sourceforge.net

Hi Dan,

Sounds like a root node selection issue to me.  Try forcing the Linux box to
be root.

Regards,

Matt

/***********************
Matt Pujol
CoreWare Product Marketing
USB and 1394 CoreWare Technologies
Consumer Custom Solutions Division

LSI Logic
2001 Danfield Court
Fort Collins, Co 80525
970-206-5816
970-206-5116 fax
matt.pujol@lsil.com
***********************/

-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Dan
Christian
Sent: Wednesday, June 18, 2003 5:28 PM
To: linux1394-devel@lists.sourceforge.net
Subject: image capture and hubs


I trying to capture some images from machine vision cameras.

When the cameras are directly connected to the card, thing usually work
fine (sometimes I have to reload the drivers).  However, if I plug them
into a hub, then nothing works.  I can see the camera, but can't get
video from it.

I've tried two different brands of hubs, and different cameras.
Re-plugging the camera doesn't help.  Re-loading the drivers doesn't
help.

I tried to build the latest snapshot, but that won't build (see separate
posting).

Any ideas?

-Dan


-------------------------------------------------------
This SF.Net email is sponsored by: INetU
Attention Web Developers & Consultants: Become An INetU Hosting Partner.
Refer Dedicated Servers. We Manage Them. You Get 10% Monthly Commission!
INetU Dedicated Managed Hosting http://www.inetu.net/partner/index.php
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel




