Date: Wed, 24 Aug 2011 14:39:37 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sbp2.c and Unit_Characteristics / ORB_size
Message-ID: <20110824143937.020f14a4@stein>
In-Reply-To: <4E53A369.1090507@bootc.net>
References: <4E538C0A.4030807@bootc.net> <20110823143105.2dd42bc2@stein>
	<4E53A369.1090507@bootc.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Chris Boot <bootc@bootc.net>
Cc: linux1394-devel@lists.sourceforge.net

On Aug 23 Chris Boot wrote:
> On 23/08/2011 13:31, Stefan Richter wrote:
> 
> [snip]
> >> but if a target were to come along with a fetch size of, say, 32
> >> quadlets, we might run into trouble.
> > Right; mostly the danger is that the OHCI does not have access to the
> > trailing part of the fetch size if there is an IOMMU present.
> 
> Yes this was my primary concern. What happens in such a case?

According to OHCI-1394 1.1 clause 13.2.7, the LLC may respond with
RCODE_DATA_ERROR or RCODE_ADDRESS_ERROR, or with truncated payload (i.e.
lesser data_length than was requested) together with RCODE_COMPLETE.  Apart
from this, the LLC is expected to continue to work normally.

In the best case, nobody notices that anything is amiss.  More likely, the
SBP-2 login transaction times out.  In the worst case, the LLC starts to
act up.
-- 
Stefan Richter
-=====-==-== =--- ==---
http://arcgraph.de/sr/



