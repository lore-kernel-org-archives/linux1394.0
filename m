Message-ID: <4261671B.4080503@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: tlabels
References: <1608f4d70504160615774e22c3@mail.gmail.com>
In-Reply-To: <1608f4d70504160615774e22c3@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 16 12:28:22 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Boris Maryshev wrote:
> What are tlabels and why there's no more left of them?

Tlabels = transaction labels.

Transactions are one type of a few of different IEEE 1394 transmissions. 
They run asynchronously. They consist of a request packet from node A to 
node B (with a short ack from B to A) and a later response packet from B 
to A (with a short ack from A to B). The amount of time that elapses 
between request and response depends on how fast B is able to process 
the request and how much traffic is on the bus.

Therefore, nodes must be able to relate responses to requests by other 
means than timing or oder of reception. That's what the tlabels in the 
packet headers are for. Tlables are 6 bit integers which are separately 
managed per node (or per bus?). This means that there may be not more 
than 64 unanswered requests per node (per bus? I think per node).

> eth1394: No more tlabels left while sending to node 0-00:1023
> eth1394: No more tlabels left while sending to node 0-00:1023
> eth1394: No more tlabels left while sending to node 0-00:1023
> and so on, quite a lot
> 
> at the same time [khpsbpkt] uses some 25% of CPU and perfomance isn't so good.

This has been discussed before but I don't remember whether it was fixed.

> I run linux 2.6.11 on both systems, of which one is SMP.

Try the 1394 drivers from linux1394.org. 2.6.11 is quite behind and 
2.6.12-rc2 is a bit behind linux1394.org.
-- 
Stefan Richter
-=====-=-=-= -=-- =----
http://arcgraph.de/sr/



