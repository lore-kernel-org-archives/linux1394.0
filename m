Message-Id: <200402241941.i1OJfeo5010398@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: DAC-100 and Bus Resets.
In-Reply-To: <00c701c3fb06$12a0a7c0$e0c2aa84@fusion>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 24 11:52:01 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: jtracy@ist.ucf.edu
Cc: linux1394-devel@lists.sourceforge.net

On 24 Feb, Judd Tracy wrote:
> The only way I have figured to receive input from it is to cause
> a bus reset. Both pulling the cable or removing the ohci modules
> seems to work but forcing a reset through libraw does not seen
> to work.

The former two workarounds are actually a bit more than just a
bus reset. They also cause topology changes. Maybe it is an issue
with bus management. (Cycle master? IRM?) Or perhaps you just
need to issue two bus resets instead of just one, for whatever
reason.
-- 
Stefan Richter
-=====-=-=-- --=- ==---
http://arcgraph.de/sr/




