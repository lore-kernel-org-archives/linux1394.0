From: Andrew de Quincey <adq_dvb@lidskialf.net>
Subject: Re: 2.6.0-test7 nforce2 ipod problem -- FIXED
References: <NDBBLGIKBJENLAMOLFHGIEOGDJAB.mknecht@controlnet.com>
In-Reply-To: <NDBBLGIKBJENLAMOLFHGIEOGDJAB.mknecht@controlnet.com>
MIME-Version: 1.0
Message-Id: <200310282131.20210.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 28 13:32:28 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

> that the common factor is the 8801B. That boils it down, I think, to on of
> the following:
>
> 1) All 8801B's
> 2) All Epox 8RDA+ motherboards
> 3) You have a bad motherboard
>
> Is there *any* realistic chance that you'd consider adding dual-boot
> capability to assess whether this works with Windows? 

To tell you the truth I always have dual boot for games and hardware testing. 
My next step would have been using softice to dump the OHCI registers raw 
from windows. However this isn't necessary.

> If not, I understand, 
> but I wouldn't know how to proceed from here. Maybe someone else would have
> an idea....

Found the problem. The Disabled bit (bit 0 (i386) of the Port Status Page of 
the PHY) for each port on the PHY is set to 1. I added a hack in to set it to 
0, and now it can see the ipod fine.

Proper patch in an hourish. Sounds like the BIOS on most machines enables the 
ports, but doesn't on mine for some reason.




