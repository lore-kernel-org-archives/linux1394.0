Message-ID: <4384D800.7090505@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Controlling power to IEEE1394 devices?
References: <4383962B.9040209@gentoo.org>
In-Reply-To: <4383962B.9040209@gentoo.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 23 13:00:10 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Daniel Drake <dsd@gentoo.org>

Daniel Drake wrote:
> I'm trying to figure out a way I can control the power to some firewire 
> cameras. I'd like to be able to turn them off, turn them on again, and 
> fully reset them (powering off and then on again would suffice).
> 
> The IIDC specifications do describe a register that can be used to power 
> on/off the cameras, however the cameras I am working on do not support 
> this (it is an optional feature).

According to IEEE 1394/1394a and IEEE 1212, a write request to the 
RESET_START core CSR, located at  FFFF F000 000C, causes a command reset 
of a node. This is not a power reset though.

As a means for power management, IEEE 1394a specifies PHY packets which 
allow to suspend and resume the physical interfaces of remote nodes. The 
format of a disable port command packet is, from MSB to LSB:
	2 bits = 0
	6 bits = phy_ID (destination of the packet)
	2 bits = 0
	4 bits = type = 8 (command packet)
	3 bits = 0
	4 bits = port
	8 bits = 0
	3 bits = command = 1 (disable port)
The format of a resume packet is, from MSB to LSB:
	2 bits = 0
	6 bits = phy_ID (sender; these packets are broadcast)
	2 bits = 0
	4 bits = type = F (resume packet)
	18 bits = 0
But this controls only power states of PHY ports and does not 
necessarily influence any higher functionality of a node. The tool 
1394commander is able to send PHY packets.

> As a last resort, I'm wondering whether the OHCI1394 architecture is 
> able to control devices in this way - can I ask it to cut the power to a 
> particular node?

AFAIK there is no way to control bus power provision or bus power 
distribution per software, if that is what you mean.
-- 
Stefan Richter
-=====-=-=-= =-== =-===
http://arcgraph.de/sr/



