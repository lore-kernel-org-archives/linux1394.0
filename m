Message-ID: <45D46B1D.6020003@jenoptik.com>
Date: Thu, 15 Feb 2007 15:15:57 +0100
From: Christian Steineck <christian.steineck@jenoptik.com>
MIME-Version: 1.0
Subject: ohci1394: Howto getting isochronous receive to work with 1394b
	(fw800)?
Content-Type: text/plain; charset=ISO-8859-15; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

i've tried to make iso receive working with speeds higher then 400 
MBit/s (firewire 800). Unfortunately i wasn't very successful yet due to 
missing kernel experiences and knowledge. So far i've figured out, that 
a maximum packet size of "PAGESIZE" (which is 4KB in most cases) is 
supported. For running higher speeds over firewire this limitation has 
to be removed. Firewire 800 supports a packet size of 8KB afaik. In my 
special case i need to transport packets with 5060 bytes of data (which 
would be something around 500Mbit/s) over the firewire 800 bus. First i 
tried to remove the if statement which denies bigger packets and wasn't 
surprised over the result. Kernel freezes *doh*. After patching my 
kernel (2.6.20) with kdb (kernel debugger) and reproducing the error an 
oops always comes up in ohci_iso_recv_task. Of course i don't think this 
is really the place where something goes wrong. Probably something was 
broken in ohci_iso_recv_init (something with dma memory allocation 
maybe?!?).

Long story short. Can someone help me with this issue. Why is there a 
maximum packet size of PAGE_SIZE (4KB) and what must be done to break 
this limitation.

I hope such problems where kept in mind while developing the alternative 
juju stack, but i need a solution which can be achieved earlier then 
inclusion of juju in the vanilla kernel tree.

Well thx for your attention

bye

Christan




