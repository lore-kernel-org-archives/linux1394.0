Message-ID: <46B7AA77.4020505@s5r6.in-berlin.de>
Date: Tue, 07 Aug 2007 01:10:47 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] fix crash in sbp2_remove_device() when dma_set_mask()
	fails
References: <20070806122059.GA1951@suse.de>
In-Reply-To: <20070806122059.GA1951@suse.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Olaf Hering wrote:
> Fix crash in sbp2_remove_device() when dma_set_mask() fails.

Thanks for finding this.  I will examine the allocation and deallocation
paths once more with your fix side by side later today, then move it
upstream.
-- 
Stefan Richter
-=====-=-=== =--- --===
http://arcgraph.de/sr/



