Date: Thu, 26 Jan 2012 23:33:12 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: ohci: add reset packet quirk for SB Audigy
Message-ID: <20120126233312.5887f70d@stein>
In-Reply-To: <4F21C91B.6090006@ladisch.de>
References: <4F21C036.2030805@ladisch.de> <20120126223430.712356a5@stein>
	<4F21C91B.6090006@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sf.net

On Jan 26 Clemens Ladisch wrote:
> Stefan Richter wrote:
> > On Jan 26 Clemens Ladisch wrote:
> >> The Audigy's SB1394 controller is actually from Texas Instruments
> >> and has the same bus reset packet generation bug, so it needs the
> >> same quirk entry.
> >
> > Is it a sure thing that they got the link from TI, not just the phy?
> 
> It's a sure thing that it has the generation bug.  This (and the vendor-
> specific registers) point to the TI connection.

Thank you; committed to linux1394.git, "fixes" branch.
-- 
Stefan Richter
-=====-===-- ---= ==-=-
http://arcgraph.de/sr/

