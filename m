Message-Id: <200210201250.g9KCokw5029537@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: rev 617 broken for kernel 2.4.19 + libraw access
In-Reply-To: <20021020025746.GA506@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 20 05:52:02 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

On 19 Oct, Ben Collins wrote:
> Seems I ommited a call to
> hpsb_set_packet_complete_task before sending off a read req.

OK, rev 623 works again, i.e. rev 621 seems to have it fixed.
-- 
Stefan Richter
-=====-=--=- =-=- =-=--
http://arcgraph.de/sr/




