Message-Id: <200402262032.i1QKWaK0032692@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: 1394a acknowledge codes
In-Reply-To: <403E1451.20600@controlnet.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 26 12:43:08 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: weihs@ict.tuwien.ac.at, mknecht@controlnet.com

On 26 Feb, Mark Knecht wrote:
> Manfred Weihs wrote:
>> I just commited your patch with a small variation:
>> In case of ACK_TARDY, I think, hpsb_packet_success should return EAGAIN, 
>> because retry makes sense (although we should wait a bit before). [...]

Yes, I actually planned to resubmit a saner patch than the
original one.

> In the case of a failing 1394 device would you go into an endless loop? 
> Maybe retry once or twice and then give up control to some higher power 
> that can make a decision?

The transaction layer certainly won't retry, it just returns an
errno which is alas not very specific. This is a pity since e.g.
an ack_tardy definitely means that the transaction should be
retried (and might very well succed a bit later) whereas some
other error conditions might mean that a retry would be rather
useless.

As far as I could see the last time I checked, some
"applications" like the nodemgr and the sbp2 driver occasionaly
implement some retry policy based on simple heuristics, not even
based on returned errno. (Another candidate for transaction retry
might be eth1394, but I am not sure about that. Never made myself
familiar with it.) I always wondered if some of the "login timed
out" failures users see every so often with sbp2 might be avoided
by a better retry policy in sbp2.

Back to Mark's question: No, the retry loops that I have spotted
so far do not run endlessly. But they also ignore the ack code.

One other note: IEEE 1394-1995 and 1394a demand a very specific
retry policy on ack_busy_{xAB}. Notice the use of "shall"
throughout the respective sections in the specs. I suppose this
is not implemented in OHCI hardware and PCILynx hardware, as it
is task of the transaction layer, not the link layer. So, as long
as we do not implement it, shouldn't we at least insert a
HPSB_NOTICE() about any received ack_busy_{xAB}?

Apart from this particular busy retry policy in the transaction
layer, I think all other retry policy belongs into the
application layer (or high level in terms of the Linux 1394
drivers).
-- 
Stefan Richter
-=====-=-=-- --=- ==-=-
http://arcgraph.de/sr/




