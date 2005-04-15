Message-ID: <42603A47.6080306@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 1394 hang on SiS chipset
References: <4257C68E.7010908@informatik.uni-bremen.de> <425EEB01.7050409@s5r6.in-berlin.de> <425F72AD.2090003@informatik.uni-bremen.de> <0EE08A06-1DC7-4937-A2F1-3F71FAFFD65D@mac.com> <42601A70.8010905@informatik.uni-bremen.de>
In-Reply-To: <42601A70.8010905@informatik.uni-bremen.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 15 15:05:18 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Arne Caspari wrote:
> I thought that the ohci driver might try harder to initialize the 
> chipset on startup but after I looked into the driver, I do not think 
> there is much more it can do.

If unplugging/replugging cables is required, then the most (driver) 
software could do about this seems to be a fast succession of several 
bus reset. Also check if some more fiddling with port status registers 
in the for(..num_ports..) loop near the end of ohci_initialize() 
accomplishes anything, e.g. enable them unconditionally or something 
like that.

However, maybe they messed up the physical interface without any chance 
to work around it using the driver of the link chip. I just looked for 
descriptions of the Saintsong Latte. Alas it does not have a CardBus 
slot or regular PCI slot to add another 1394 adapter. But there is a 
connector at one edge of the motherboard. Could this be a port for a PCI 
riser card?
-- 
Stefan Richter
-=====-=-=-= -=-- -====
http://arcgraph.de/sr/



