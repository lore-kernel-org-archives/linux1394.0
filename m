Message-Id: <200403242100.i2OL0Fok011532@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: khpsbpkt: kfree_skb passed an skb still on a list
In-Reply-To: <orn066kygo.fsf@livre.redhat.lsd.ic.unicamp.br>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 24 13:01:11 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: oliva@lsd.ic.unicamp.br
Cc: linux1394-devel@lists.sourceforge.net

On 24 Mar, Alexandre Oliva wrote:
> I'd had a number of `aborting sbp2 command' error before, but those
> don't appear to be critical.

Depends on what is critical in your eyes. Aborted commands are
generally critical WRT data integrity.
-- 
Stefan Richter
-=====-=-=-- --== ==---
http://arcgraph.de/sr/




