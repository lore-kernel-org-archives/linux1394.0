Message-ID: <45F8F4EA.9050709@s5r6.in-berlin.de>
Date: Thu, 15 Mar 2007 08:25:30 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bugme-new] [Bug 8198] New: udevd triggers oops when walking
	through /sys
References: <200703150049.l2F0nwDN021600@fire-2.osdl.org>
	<20070314184922.b9252598.akpm@linux-foundation.org>
In-Reply-To: <20070314184922.b9252598.akpm@linux-foundation.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux1394-devel@lists.sourceforge.net, bugme-daemon@bugzilla.kernel.org

I wrote:
> module/eth139

module/eth1394 of course

Also, it is not unlikely that Ubuntu added that symlink earlier than
mainline.

Fedora, which is what the reporter uses, has another bug report of a
hard-to-trigger sysfs bug; this one caused by haldeamon:
https://bugzilla.redhat.com/bugzilla/show_bug.cgi?id=188140
-- 
Stefan Richter
-=====-=-=== --== -====
http://arcgraph.de/sr/



