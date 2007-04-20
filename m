Message-ID: <46290D9F.2060207@s5r6.in-berlin.de>
Date: Fri, 20 Apr 2007 20:59:43 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ohci1394: remove unnecessary rcvPhyPkt bit flipping in
	LinkControl register
References: <20070420115954.GA3045@chrom.inf.tu-dresden.de>
In-Reply-To: <20070420115954.GA3045@chrom.inf.tu-dresden.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bernhard Kauer <kauer@os.inf.tu-dresden.de>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org

Bernhard Kauer wrote:
> Remove the unneeded code that clears, sets and again clears the
> rcvPhyPkt bit in the ohci1394 LinkControl register in ohci_initialize().

Committed to linux1394-2.6.git. Thanks,
-- 
Stefan Richter
-=====-=-=== -=-- =-=--
http://arcgraph.de/sr/



