From: "Matt Pujol" <mattp@lsil.com>
Subject: RE: isochronous bandwith
Message-Id: <LCEIIHMNDMMNBIKJGOEKCENCDKAA.matt.pujol@lsil.com>
MIME-Version: 1.0
In-Reply-To: <3EB159F6.3010409@gmx.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  2 11:33:12 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthias Wenzel <maZZoo@gmx.de>, linux1394-devel@lists.sourceforge.net

Matthias,

You could design your app to use more than one isoc channel.  It wouldn't
even have to be non-compliant.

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
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of
Matthias Wenzel
Sent: Thursday, May 01, 2003 11:32 AM
To: linux1394-devel@lists.sourceforge.net
Subject: isochronous bandwith


Hi,

1)
Could anyone confirm whether it is possible to transmit the full 400
Mbps in isochronous transfer mode.
Where will I run into bottlenecks first (e.g. chipset, DMA, PCI-bus,
user-space to kernel-space transfer)?

I need this for a non-standard home-brew kind of application.

2)
Will it be possible (mainly by adopting the driver-code) to transmit
(isoch.) data even when no device is connected on the bus?


thanks for any hints,

Matthias

--
good from far
far from good
windows (tm).



-------------------------------------------------------
This sf.net email is sponsored by:ThinkGeek
Welcome to geek heaven.
http://thinkgeek.com/sf
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel




