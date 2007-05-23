Message-ID: <46542248.3090507@s5r6.in-berlin.de>
Date: Wed, 23 May 2007 13:15:20 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [GIT PULL] ieee1394 fixes post 2.6.22-rc2
References: <tkrat.1171a59b9de88f9c@s5r6.in-berlin.de>
	<tkrat.5299b7dd67007e8c@s5r6.in-berlin.de>
In-Reply-To: <tkrat.5299b7dd67007e8c@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

I wrote on 2007-05-19:
> Linus, please pull from the for-linus branch at
> 
>     git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git for-linus
> 
> to receive the following IEEE 1394 subsystem updates:
> 
>   - fix regression in 2.6.22-rc1:
>     raw1394 asynchronous transmit was broken
> 
>   - fix old bug in raw1394:
>     32bit compat code for 64bit kernels was broken and incomplete
> 
>   - fix old eth1394 bug:
>     packets were frequently dropped in transmit path
>     (This fixes only the most common type of failure, tlabel exhaustion.)
> 
>   - trivial sbp2 fix

Linus,

if you didn't pull already, please don't.  Rather wait for my next batch
of -rc fixes.  At the moment it looks as if I should postpone raw1394's
32bit compat fixes (or call them feature addition) until after the
release of 2.6.22 to ensure we get them right.

Thanks,
-- 
Stefan Richter
-=====-=-=== -=-= =-===
http://arcgraph.de/sr/



