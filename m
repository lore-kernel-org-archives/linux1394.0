Message-ID: <46A906F7.7010402@s5r6.in-berlin.de>
Date: Thu, 26 Jul 2007 22:41:27 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH resend] ieee1394: remove old isochronous ABI
References: <tkrat.6383600ec76139e7@s5r6.in-berlin.de>
	<200707182312.09367.dan@dennedy.org>
In-Reply-To: <200707182312.09367.dan@dennedy.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Dan Dennedy wrote on 2007-07-19:
> I agree to it. Or, we can just let it die with the old stack as the new one 
> matures.

Maybe I really should have dropped that, just to avoid any additional
confusion to what the addition of the new stack may have caused.  Alas I
decided to flush my patch queue to Linus early in his latest merge
window (so that I don't have work with adaptions to in-kernel API
changes) and included the removal patch in my pull request on 2007-07-10.

Of course it could be reverted if there is need to do so.

On the other hand, this removal is a heads-up that there is an interface
cleanup going on, while this particular step has a rather low actual
impact on current userspace.  Plus, if it motivates one or the other
dvgrab 1.x user to give your almost brand new dvgrab 2.x a chance, then
the better.  :-)
-- 
Stefan Richter
-=====-=-=== -=== ==-=-
http://arcgraph.de/sr/



