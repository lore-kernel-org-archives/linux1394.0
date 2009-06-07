Message-ID: <4A2BCEBE.5050709@s5r6.in-berlin.de>
Date: Sun, 07 Jun 2009 16:29:18 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC patch] Update to firewire-ipv4
References: <20090518170806.GA32034@redhat.com>
	<tkrat.934b5ac37159f525@s5r6.in-berlin.de>
In-Reply-To: <tkrat.934b5ac37159f525@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> The combination of the initial patch from 2009-05-08 + this incremental
> update from 2009-05-18, rebased on top of all my latest updates, notably
> the proposed header files reorganization, can be found at
> http://user.in-berlin.de/~s5r6/linux1394/pending/962-firewire-add-ipv4-support.patch
> 
> I will proceed to add stylistic updates and such in the hope to have
> something to show to LKML soon.

Here are some things which I hope to work on during the coming week:
   - fix ipv4_priv and ipv4_node lifetime logic
   - use proper accessors for unaligned data
   - annotate big endian types
   - handle bus resets per spec
-- 
Stefan Richter
-=====-==--= -==- --===
http://arcgraph.de/sr/



