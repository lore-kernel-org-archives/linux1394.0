Message-ID: <3DB2FC0E.6000104@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: Changes to hpsb_send_packet()
References: <m3bs5phxoi.fsf@DK300KRH.bang-olufsen.dk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 20 11:56:02 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <hogsberg@users.sourceforge.net>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Kristian Hogsberg wrote:
> I just found out that your branch adds a lot stuff to
> hpsb_send_packet().  I've looked into it briefly, and I can see it
> copies header and data together so we can give the packet to
> hpsb_packet_received(). Could you explain why it's necessary now?

You can find a complete description of that mechanism in my posting from 
June 20th (if you want, I can re-post it, but I assume, that you have it 
in you mailbox).
Short description follows:
I introduced a kind of loopback functionality in the core driver, so 
that highlevel drivers need not (and should not) make a difference 
between local and remote requests. If a highlevel driver has to send 
(for example) a read request to node X, it needs not check if node X is 
itself or a remote node. It just sends an appropriate packet to node X 
using hpsb_send_packet. And hpsb_send_packet will decide whether to hand 
over this packet to a lowlevel driver (if it is a remote request) or (in 
case of a local request) to call hpsb_packet_received, which forwards 
the packet to the highlevel driver, that mapped that address range (if 
and), and will send a response packet (which will pass the loopback as 
well).
So I added more transparency to the core and took advantage of that 
mechanism in my extensions to raw1394, that allow response generation 
from user space.

I hope, I did not confuse you too much. It is a bit complicated to 
explain that without a sheet of paper and a pencil ;-)

Manfred




