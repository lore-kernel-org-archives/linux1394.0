Message-Id: <200402290008.i1T08BYA031596@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: trunk drivers freeze during/after init
In-Reply-To: <20040228220121.GA11537@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 28 16:20:04 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

On 28 Feb, Ben Collins wrote:
> Do you have preempt enabled or something? I've been using that code for
> days with no problems.

Preempt on or off makes no difference.

> Can you add pritnk's inside of hpsb_packet_ctor on enter and exit of
> that function to see if it's stopping inside of it?

I did. When I inserted the modified driver the 1st time (with
empty 1394 bus) it seemed to work fine suddenly.
hpsb_packet_ctor() was entered and exited several times and the
broadcast was sent. (It was followed by an "unsolicited response
packet received - tcode mismatch" though.) After that I wanted to
modprobe -r ohci1394 but modprobe did not return so I rebooted
orderly.

I tested the same kernel and the same modules some times more
after that; now the original behaviour was back: System freezes
completely, the last line that goes through to the log is that
from ohci1394 initialization or from the selfid stage. I.e. no
evidence that hpsb_packet_ctor() was even entered.

Now I realized that my method to watch the log (through syslogd's
/var/log/messages) is inadequate for such kind of failures. #-|
When I put klogd output back to a text console, I see this when
the screen freezes:

hpsb_alloc_packet() is entered twice or more (I added printks
there too. All other printk()s are already off the screen.)
ieee1394: unsolicited response packet received - tcode mismatch
Unable to handle kernel paging request at virtual address 00100104
 printing eip:
e0a8daa8
*pde = 00000000
Oops: 0002 [#1]
CPU: 0
EIP: 0060:[<e0a8daa8>] Not tainted
[...et cetera pp...]
 <0>Kernel panic: Fatal exception in interrupt
In interrupt handler - not syncing

Just to be sure I reverted to Rev 1165 once again and it does
indeed not freeze...
-- 
Stefan Richter
-=====-=-=-- --=- ===--
http://arcgraph.de/sr/




