Message-ID: <4455D27E.8040306@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ieee1394 system problem
References: <20060430173534.24164.qmail@web32812.mail.mud.yahoo.com>
In-Reply-To: <20060430173534.24164.qmail@web32812.mail.mud.yahoo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May  1 02:23:11 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: k_ruml@yahoo.com
Cc: linux1394-devel@lists.sourceforge.net

Kevin Ruml wrote:
>      I had submitted a bugreport to Debian a while ago
> on an issue I was having with ieee1394 video capture
> (see: http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=246897 )
...
>      From the above-referenced bugreport, the versions
> of software have changed (I'm running kernel 2.6.16 on
> Debian Sid now, plus everything else up-to-date), but
> the problem still persists.  To give a summary, I have
> a Sony camcorder (not DV, just analog) and a Datavideo
> DAC-100 converter to get it into ieee1394 for Kino to
> import to my computer through an iWill ieee1394 PCI
> card.  Everything worked fabulously with kernels up to
> 2.4.20, but nothing after that.
...
> The one thing I
> found related to the error messages was adding
> "options ieee1394 disable_irm=1" to the modprobe
> process, but it didn't solve the problem, just kept
> the "ieee1394: Current remote IRM is not 1394a-2000
> compliant" messages from coming up during booting.

"ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting..." 
is not an error, just a routine as mandated by IEEE 1394a-2000. Some 
devices which are only IEEE 1394-1995 compliant do not respond to this 
as they should. And when that reset succeeded and the local node became 
IRM, Linux 2.6.14 and before had another routine which disturbed IEEE 
1394-1995 devices even more; that routine was implemented in a 
friendlier way in Linux 2.6.15. My wishful think is that disable_irm=1 
is not needed anymore since Linux 2.6.15.

However. Your problem description looks to me like a mix of high-level 
problems (the IRM business, which should be resolved by Linux 2.6.15 or, 
if not, can be worked around with disable_irm=1) and of low-level 
problems. I suspect a look at the diff of ohci1394.c from 2.4.20 to 
2.4.21 could be a start to hunt down the latter.

> Those errors still happen when I try to capture video
> in Kino until I turn off the DAC-100.

Do you mean Kino's "Reset Handler received" messages?
-- 
Stefan Richter
-=====-=-==- -=-= ----=
http://arcgraph.de/sr/



