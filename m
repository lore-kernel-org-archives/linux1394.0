Message-ID: <D4F6801074247B47866427E4C19894A715D429@MAIL-KDPM>
From: MINI MOL <MINI@nestec.net>
Subject: RE: 1394.1 Bridge using Linux
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 11 23:42:04 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Danilo Reinhardt <Danilo.Reinhardt@de.bosch.com>
Cc: linux1394-devel@lists.sourceforge.net

Hi,

The 1394 OHCI cards does not support snoop mode.
But the 1394 PCILynx cards from TI has support for snooping.
The PCILynx driver that comes with the linux 1394 stack does not have
snooping support.

But there is a simple open source driver viz. nosy available which supports
snooping.
You can base your work on that. More details can be had from
http://bitplanet.net/nosy/

Regards,
Mini

-----Original Message-----
From: Danilo Reinhardt [mailto:Danilo.Reinhardt@de.bosch.com]
Sent: Friday, March 12, 2004 12:38 PM
To: linux1394-devel@lists.sourceforge.net
Subject: 1394.1 Bridge using Linux


Hi,

does anybody tried to create an 1394.1 bridge using a pc and 2 1394
cards? I figured out that ohci doesn't define a snoop mode, but maybe
there some vendor dependend  (and not documented) ways to enable such a
mode. 

Bye Dan



-------------------------------------------------------
This SF.Net email is sponsored by: IBM Linux Tutorials
Free Linux tutorial presented by Daniel Robbins, President and CEO of
GenToo technologies. Learn everything from fundamentals to system
administration.http://ads.osdn.com/?ad_id=1470&alloc_id=3638&op=click
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel



