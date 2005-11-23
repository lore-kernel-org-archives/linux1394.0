Message-ID: <4384E500.10605@gentoo.org>
From: Daniel Drake <dsd@gentoo.org>
MIME-Version: 1.0
Subject: Re: Controlling power to IEEE1394 devices?
References: <4383962B.9040209@gentoo.org> <4384D800.7090505@s5r6.in-berlin.de>
In-Reply-To: <4384D800.7090505@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 23 13:55:01 2005
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> As a means for power management, IEEE 1394a specifies PHY packets which 
> allow to suspend and resume the physical interfaces of remote nodes. The 
> format of a disable port command packet is, from MSB to LSB:
>     2 bits = 0
>     6 bits = phy_ID (destination of the packet)
>     2 bits = 0
>     4 bits = type = 8 (command packet)
>     3 bits = 0
>     4 bits = port
>     8 bits = 0
>     3 bits = command = 1 (disable port)
> The format of a resume packet is, from MSB to LSB:
>     2 bits = 0
>     6 bits = phy_ID (sender; these packets are broadcast)
>     2 bits = 0
>     4 bits = type = F (resume packet)
>     18 bits = 0
> But this controls only power states of PHY ports and does not 
> necessarily influence any higher functionality of a node. The tool 
> 1394commander is able to send PHY packets.

Ok, this looks worth trying at least. Any hints on those phyid and port 
fields? I can see phyid's 0 and 1 mentioned in the ohci1394 debug output, but 
I'm not sure what port is referring to.

I assume the resume packet is more of a global wake-up since it has no 
destination field and is broadcasted..?

> AFAIK there is no way to control bus power provision or bus power 
> distribution per software, if that is what you mean.

Yeah, thats what I mean. Oh well. Thanks for your input.

Daniel



