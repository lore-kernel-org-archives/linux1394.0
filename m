MIME-Version: 1.0
Message-ID: <16478.29933.495326.486688@cargo.ozlabs.ibm.com>
From: Paul Mackerras <paulus@samba.org>
Subject: Re: oops in hpsbpkt_thread
In-Reply-To: <20040321140107.GX2255@phunnypharm.org>
References: <16477.34063.925279.380539@cargo.ozlabs.ibm.com>
	<20040321140107.GX2255@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 21 22:12:15 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

I forget to mention in my previous message that I merged the
drivers/ieee1394 from my 2.6.4-rc1 tree into my current tree (except
for the dma mapping changes), and now it doesn't oops.  So it is
definitely something in the recent ieee1394 changes.

Paul.



