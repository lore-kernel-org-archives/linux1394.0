Message-ID: <3FA68289.9050509@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: OHCI card does not send acknowledge
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov  3 08:31:04 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Using a 1394 bus analyzer I observed the following problem:

I have a PC with  an OHCI card running linux 2.4.22 (with the original 
1394 driver, which AFAIK is quite up to date) and another 1394 device in 
the network (and the bus analyzer).
Now I send asynchronous requests (read requests) from the PC to the 
other node.
For some requests (around 5% to 10% of the requests) I observed this:
The pc sends the request packet and the other node sends ack_pending. 
Then (about 4 ms later) the other node sends the response packet, but 
the pc does not send an acknowledge. The response packet is completely 
ignored by the pc. In my userspace application I get a timeout.

This is very annoying. It leads to strange effects, if that happens for 
instance to transactions that manipulate the IRM registers (you 
manipulate the channels_available register, get a timeout, and when you 
retry the channel is already allocated).

I am not sure, if it is a hardware or software problem. Since 
acknowledging of packets is done by hardware, that indicates a hardware 
problem. But since I observed the same problem with two different types 
of OHCI cards, I guess, that there could be a problem with the driver.

I do not see this problem, when using a pcilynx card.

Manfred




