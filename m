From: Philippe =?ISO-8859-15?Q?Gramoull=E9?= <philippe.gramoulle@mmania.com>
Subject: Remote root is not IRM capable , 2.5.65 BK
Message-Id: <20030318143316.645afbd7.philippe.gramoulle@mmania.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 18 05:34:08 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux IEEE 1394 Devel Mailing List <linux1394-devel@lists.sourceforge.net>

Hi,

First post to this list :o)

Atfer i was given a DV camcorder and DELL Inspiron 8000 to play with, i tried 2.5.64 BK
and it work nicely out of the box , i could capture videos from the camcorder with dvgrab.

I know there are quite a lot of changes going on in 2.5 & IEEE1394 but here is what i got using
the same hardware setup:

Mar 18 12:50:31 laptop kernel: ieee1394: contents: ffc01d60 ffc00000 00000000 3dae0404
Mar 18 12:50:32 laptop kernel: ieee1394: unsolicited response packet received - np
Mar 18 12:50:32 laptop kernel: ieee1394: contents: ffc02160 ffc00000 00000000 3dae0404
Mar 18 12:50:32 laptop kernel: ohci1394_0: SelfID received, but NodeID invalid (probably new bus reset occurred): 0000FFC0
Mar 18 12:50:32 laptop kernel: ieee1394: ConfigROM quadlet transaction error for node 00:1023
Mar 18 12:50:32 laptop kernel: ieee1394: Remote root is not IRM capable, resetting...
Mar 18 12:50:58 laptop last message repeated 11500 times
Mar 18 12:50:58 laptop kernel: ieee1394: unsolicited response packet received - np
Mar 18 12:50:58 laptop kernel: ieee1394: contents: ffc02560 ffc00000 00000000 3dae0404
Mar 18 12:50:59 laptop kernel: ieee1394: unsolicited response packet received - np
Mar 18 12:50:59 laptop kernel: ieee1394: contents: ffc02960 ffc00000 00000000 3dae0404
Mar 18 12:50:59 laptop kernel: ieee1394: unsolicited response packet received - np
Mar 18 12:50:59 laptop kernel: ieee1394: contents: ffc02d60 ffc00000 00000000 3dae0404
Mar 18 12:51:00 laptop kernel: ieee1394: ConfigROM quadlet transaction error for node 00:1023
Mar 18 12:51:27 laptop kernel: ohci1394_0: SelfID received, but NodeID invalid (probably new bus reset occurred): 0000FFC0
Mar 18 12:51:27 laptop kernel: ieee1394: Remote root is not IRM capable, resetting...
Mar 18 12:51:31 laptop last message repeated 2007 times
Mar 18 12:51:31 laptop kernel: ieee1394: unsolicited response packet received - np
Mar 18 12:51:31 laptop kernel: ieee1394: contents: ffc03160 ffc00000 00000000 3dae0404
etc...

I got the folloging message when i insert the ohci1394.o module :
ieee1394: ConfigROM quadlet transaction error for node 00:1023

I tried with latest svn checkout few minutes ago and i have the same problem but
output is less verbose.

Thanks,

Philippe





