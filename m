Message-ID: <3FABF59D.5060505@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: OHCI card does not send acknowledge
References: <3FA68289.9050509@ict.tuwien.ac.at>
In-Reply-To: <3FA68289.9050509@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov  7 11:43:17 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Manfred Weihs wrote:
> other node.
> For some requests (around 5% to 10% of the requests) I observed this:
> The pc sends the request packet and the other node sends ack_pending. 
> Then (about 4 ms later) the other node sends the response packet, but 
> the pc does not send an acknowledge. The response packet is completely 
> ignored by the pc. In my userspace application I get a timeout.

I investigated the problem a bit more, and it turned out, that the other 
node somtimes did not wait long enough after the cycle start packet. It 
sent the response packet before a subaction gap after the cycle start 
packet was over. Therefore the ohci card regarded this packet as 
received during the isochronous phase (the ohci specification says that 
such packets are ignored) and ignored it.

Manfred




