Message-ID: <46FFD286.5060209@s5r6.in-berlin.de>
Date: Sun, 30 Sep 2007 18:44:54 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [1/3] 2.6.23-rc6: known regressions v2 --- ieee1394, empty suspend
	stopped working
References: <46EB436E.6030509@googlemail.com>
	<46ECF8C8.5040308@s5r6.in-berlin.de>
	<200709161409.14908.rjw@sisk.pl>
In-Reply-To: <200709161409.14908.rjw@sisk.pl>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Rafael J. Wysocki" <rjw@sisk.pl>
Cc: Gabriel C <nix.or.die@googlemail.com>, Michal Piotrowski <michal.k.k.piotrowski@gmail.com>, Ben Collins <ben.collins@ubuntu.com>, LKML <linux-kernel@vger.kernel.org>, Pavel Machek <pavel@ucw.cz>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net, Linus Torvalds <torvalds@linux-foundation.org>

Rafael J. Wysocki wrote on 2007-09-16:
[me having trouble to set something up to reproduce the regression]
> Can you please try "echo test > /sys/power/disk" before the hibernation?
> 
> After that "echo disk > /sys/power/state" should only "suspend" the box
> for several seconds and come back to the command prompt.
> 
> If that fails, please try
> 
> # echo testproc > /sys/power/disk
> # echo disk > /sys/power/state
> 
> and see if this returns to the command prompt.

Sorry for keeping silence, but there is too much else going on here at
the moment.  If I find time to follow up reasonably soon, I'll do.
Thanks for the advice.
-- 
Stefan Richter
-=====-=-=== =--= ====-
http://arcgraph.de/sr/



