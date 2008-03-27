Message-ID: <47EAE683.7010500@s5r6.in-berlin.de>
Date: Thu, 27 Mar 2008 01:12:51 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: plug dma memory leak in AR handler
References: <200803251647.16227.jwilson@redhat.com>
	<200803261737.30717.jwilson@redhat.com>
In-Reply-To: <200803261737.30717.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Jarod Wilson wrote:
> So as it turns out, while this is indeed a leak that needs to be plugged, it 
> does NOT remedy the 'out of iommu space' issue, it just delays it a while 
> longer. Still working on tracing the root cause of the memory exhaustion.

Do you want to change the wording of the patch description before I 
submit it upstream?
-- 
Stefan Richter
-=====-==--- --== ==-==
http://arcgraph.de/sr/



