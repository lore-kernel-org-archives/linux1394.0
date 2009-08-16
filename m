Message-ID: <4A87F390.6030103@s5r6.in-berlin.de>
Date: Sun, 16 Aug 2009 13:54:56 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: nosy with PCILynx (not v2)
References: <679454181.5166291250419205072.JavaMail.root@zimbra1-e1.priv.proxad.net>
	<4A87E2BE.7030807@joow.be>
In-Reply-To: <4A87E2BE.7030807@joow.be>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
> Olivier Cloirec wrote:
>> As far as I can remember, the card worked at S100 and S200 with this 
>> configuration:
>> Audio -- OHCI (linux) -- OHCI (Windows)
>> where OHCI driver was set to S100 or S200, thanks to Stefan advice.
> 
> The question is whether this setting will force the PHY to act as an 
> S200 device when passing on traffic from other nodes, or whether this 
> setting will only affect the traffic the node itself generates.

The driver manipulation which I suggested only affects the speed of 
outbound requests and outbound responses.  (Outbound from the PC on 
which the modified ieee1394 driver is running.)  The self ID of that PC 
and the link speed field in its config ROM will still show the original 
maximum speed, hence other nodes may still send packets at the original 
speed to the PC, or to nodes for which the PC will merely act as 
repeater because it sits in the middle of the bus.

The link speed field in the config ROM can be changed too:  In 
ohci1394_pci_probe() in ohci1394.c, replace
	host->csr.lnk_spd = reg_read(ohci, OHCI1394_BusOptions) & 0x7;
by
	host->csr.lnk_spd = IEEE1394_SPEED_100;
But whether other nodes will care about it is another question.  Only 
very sophisticated firmwares would look at it.

The PHY speed field in the self ID which the PC emits to other nodes 
cannot be manipulated by the drivers AFAICT.  Among else, the self ID 
determines how other nodes will use the PC as a repeater;  traffic 
between Windows and Audio in the example topology above will therefore 
happen at S400.
-- 
Stefan Richter
-=====-==--= =--- =----
http://arcgraph.de/sr/



