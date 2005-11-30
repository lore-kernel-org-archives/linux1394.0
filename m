Message-ID: <438E1468.3090506@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Addendum III (Promised: the last one :) Re: [PPC] 2.6.14.1: Loading
 FireWire disk fails. [ ... ]"
References: <20051113181401.GA3038@localhost> <20051126204300.GB2901@localhost> <20051126221454.GD2901@localhost> <4389C6EE.1070800@s5r6.in-berlin.de> <20051127171731.GA2899@localhost> <438A4476.9010601@s5r6.in-berlin.de> <20051129232728.GA3267@localhost> <438D6611.4030000@s5r6.in-berlin.de> <20051130191603.GA2891@localhost> <20051130195020.GB2891@localhost>
In-Reply-To: <20051130195020.GB2891@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 30 13:08:01 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Wolfgang Pfeiffer <roto@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

Wolfgang Pfeiffer wrote:
> $ sudo gscanbus 
> /home/shorty/.gtkrc.mine:2: error: unexpected identifier `xthickness', expected character `}'

I assume this is harmless.

> Error while reading from IEEE1394: : Resource temporarily unavailable

Happens during bus resets in short succession. A series of bus resets 
should usually end quickly. Else there is something wrong, more likely 
with hardware than with software.

> Error while reading from IEEE1394: : Invalid argument

Hm.

> So I just repeated the whole test, this time without the IEEE1394
> errors above (but still with the ".gtkrc.mine:2: error") and it
> seems there are only minor differences for the 
> S400 Unknown 
> output, where this time I get different results for Port0, Port1, Port2:
> 
> 
> --------------------------------------------------
> SelfID Info
> -----------
> Physical ID: 1
> Link active: No
> Gap Count: 63
> PHY Speed: S400
> PHY Delay: <=144ns
> IRM Capable: No
> Power Class: -1W
> Port 0: Connected to parent node
> Port 1: Not connected
> Port 2: Connected to child node
> Init. reset: No
> 
> CSR ROM Info
> ------------
> GUID: 0x0000000000000000
> Node Capabilities: 0x00000000
> Vendor ID: 0x00000000
> Unit Spec ID: 0x00000000
> Unit SW Version: 0x00000000
> Model ID: 0x00000000
> Nr. Textual Leafes: 0
> 
> Vendor: (null)
> Textual Leafes: 
> 
> AV/C Subunits
> -------------
> N/A
> 
> --------------------------------------------------
> 
> Not being sure on those different port results: Perhaps I simply
> plugged the Firewire cable to a different connector at the SCSI board
> (I have 2 of those connectors at this board).

Port numbers are fixed, unlike the physical ID and unlike who is parent 
and who is child. IOW which port is connected and which is not depends 
on where you plug something in, while the physical ID of a node and the 
roles of connected neighbour nodes is somewhat random. (If IRM is 
enabled, Linux tries to become the topmost parent = root node = the one 
with the highest physical ID with a software-issued bus reset.)

> But in the end I don't know whether the "unknown" output above is
> related to the SCSI disk here at all ...

Is there a 3rd device except the Powerbook and the Disk?

So far I assumed you had a hub, e.g. an Apple Cinema Display. However 
there are also devices which have a built-in hub. These show up as two 
nodes while one would expect to see only one node. Such devices consist 
internally of a PHY chip (the one with external connectors, with one 
more port than externally visible), another PHY, and a link layer 
controller; the latter two possibly being integrated in a single chip. I 
don't know if the SYM13FW501 is only a LLC or an integrated LLC & PHY. 
The TSB41LV03A is a 3-port PHY.

However it doesn't matter much if the device has one or two PHYs.
-- 
Stefan Richter
-=====-=-=-= =-== ====-
http://arcgraph.de/sr/



