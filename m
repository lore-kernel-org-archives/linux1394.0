Message-ID: <4518EBEA.5060106@s5r6.in-berlin.de>
Date: Tue, 26 Sep 2006 10:59:22 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: RFC: raw1394 security sandbox patch
References: <200609241701.23365.dan@dennedy.org>
	<4518E697.5050503@s5r6.in-berlin.de>
In-Reply-To: <4518E697.5050503@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I wrote:
> (As mentioned before, a concept which switches access types
> conditionally _on_ rather than switching them conditionally off would be
> arguably more secure.

What if we deny async read/write/lock access by default but enable it
(for address ranges or totally) if a device was bound to the raw1394
driver? See raw1394_id_table. Does this cover all protocols we want open
for unprivileged async access?

Of course this would make unprivileged access impossible until nodemgr
finished rescanning the node after each bus reset, or with
ieee1394.disable_nodemgr=1.

> But then, neither can this be ultimately secure
> --- in the theoretical cases of multi-unit devices or of badly placed
> non-standard CSRs --- nor does this seem really necessary to address
> most of raw1394 related security concerns.)
-- 
Stefan Richter
-=====-=-==- =--= ==-=-
http://arcgraph.de/sr/



