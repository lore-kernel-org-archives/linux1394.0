Message-ID: <438E2747.6030409@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Addendum III (Promised: the last one :) Re: [PPC] 2.6.14.1: Loading
 FireWire disk fails. [ ... ]"
References: <20051126204300.GB2901@localhost> <20051126221454.GD2901@localhost> <4389C6EE.1070800@s5r6.in-berlin.de> <20051127171731.GA2899@localhost> <438A4476.9010601@s5r6.in-berlin.de> <20051129232728.GA3267@localhost> <438D6611.4030000@s5r6.in-berlin.de> <20051130191603.GA2891@localhost> <20051130195020.GB2891@localhost> <438E1468.3090506@s5r6.in-berlin.de> <20051130215456.GE2891@localhost>
In-Reply-To: <20051130215456.GE2891@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 30 14:29:02 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Wolfgang Pfeiffer <roto@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

Wolfgang Pfeiffer wrote:
> On Wed, Nov 30, 2005 at 10:06:48PM +0100, Stefan Richter wrote:
>>Is there a 3rd device except the Powerbook and the Disk?
> 
> A 3rd device attached connected to the one Firewire connector? No.
...
>>However 
>>there are also devices which have a built-in hub. These show up as two 
>>nodes while one would expect to see only one node. Such devices consist 
>>internally of a PHY chip (the one with external connectors, with one 
>>more port than externally visible), another PHY, and a link layer 
>>controller; the latter two possibly being integrated in a single chip. I 
>>don't know if the SYM13FW501 is only a LLC or an integrated LLC & PHY. 
>>The TSB41LV03A is a 3-port PHY.
> 
> Yes. But I didn't understand much ... :) 

Well, in short: A node which is displayed by gscanbus is usually, but 
not necessarily, a separate device. A few devices are shown as two nodes 
simply because they have internal hardware like two normal nodes. That 
is what I called PHY chip (physical interface; just the most basic 
circuitry which attaches to the FireWire plugs).

The Link Layer Controller is another FireWire chip, e.g. the OHCI host 
adapter in PCs or the SBP-2 to IDE bridge in storage devices. FireWire 
hubs or repeaters don't have LLCs, all other FireWire devices do have one.

Since you have no other FireWire device, your disk's SYM13FW501 is most 
likely an integrated LLC & PHY (I can't find documentation on the net), 
and for some reason Datafab put another PHY on the board, the 
TSB41LV03A. The Winbond chip is an EEPROM which contains the firmware.

But as I said, it doesn't matter except that gscanbus and the kernel log 
look like there was another device.
-- 
Stefan Richter
-=====-=-=-= =-== ====-
http://arcgraph.de/sr/



