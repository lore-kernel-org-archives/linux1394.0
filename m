Message-ID: <3FB638C1.5090509@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: ohci hotplug problem
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 15 06:32:11 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

I encountered the following problem using Linux 2.4.22 with the original 
1394 driver.
I have a notebook with integrated IEEE 1394 support. So after loading 
the linux1394 modules I see one ohci1394 card.
Then I insert a pcmcia ohci card. The driver detects the card, I get the 
message "ohci1394_1: OHCI-1394 1.0 (PCI): IRQ=[10] 
MMIO=[10000000-100007ff] Max Packet = [1024]".
Then the PC hangs, I cannot do anything. When I remove the pcmcia card, 
it reboots.
I have no problem, if I load the ohci driver after the card was 
inserted. Then I see both ohci cards and everything is fine.
But I cannot insert the card, when ohci1394 is already loaded.

It seems, that the problem is fixed in trunk, because with linux 
2.6.0test9 I do not have this problem.

Manfred




