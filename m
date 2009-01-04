Message-ID: <4960EB9E.1030101@s5r6.in-berlin.de>
Date: Sun, 04 Jan 2009 18:02:22 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire-cdev: ioctls needed for libraw1394's
	raw1394_channel_modify and raw1394_bandwidth_modify?
References: <tkrat.077384cf6b8148ce@s5r6.in-berlin.de>	
	<1230884541.21144.376.camel@localhost.localdomain>	
	<495DF776.4020003@s5r6.in-berlin.de>	
	<1231021063.21144.449.camel@localhost.localdomain>	
	<496002AF.1010902@s5r6.in-berlin.de>
	<1231047259.21144.456.camel@localhost.localdomain>
In-Reply-To: <1231047259.21144.456.camel@localhost.localdomain>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dcm@acm.org
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> There is one limitation with the current stack:  If you do a transaction
> once every 50ms, they will _never_ timeout because the timer keeps
> getting postponed.  I'm not sure how big a deal that is, but I can
> imagine there might be applications out there that do transactions
> continuously (libdc1394 is not one of them).

Yes, this is a possible though not very likely corner-case issue.  There
is also another much less likely corner case in which transactions time
out too early.

It could very well be that the author was aware of these issues but
chose simplicity over super accurateness...  However, I'd like to
address this eventually when I get the time.
-- 
Stefan Richter
-=====-==--= ---= --=--
http://arcgraph.de/sr/



