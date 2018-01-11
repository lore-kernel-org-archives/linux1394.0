Subject: Re: [PATCH] firewire-ohci: work around oversized DMA reads on JMicron
 controllers
References: <20171103112857.12426-1-marcan@marcan.st>
 <554bac12-e021-2541-6812-ae9a4e0c96ba@ladisch.de>
 <20171112220529.4cf6c5b5@kant>
From: Hector Martin 'marcan' <marcan@marcan.st>
Message-ID: <5ec332fc-136d-11cc-fc0d-e95a00d6b133@marcan.st>
Date: Thu, 11 Jan 2018 11:31:02 +0900
MIME-Version: 1.0
In-Reply-To: <20171112220529.4cf6c5b5@kant>
Content-Language: es-ES
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On 2017-11-13 06:05, Stefan Richter wrote:
> Thanks Hector for the troubleshooting and for the patch.
> Thanks Clemens for the review.
> 
> It's been a while since I last reviewed and tested kernel patches, and
> also my main FireWire equipped PC is currently tied up in work for which
> reboots aren't desirable.  But I am updating a long unused secondary
> FireWire'd PC right now and give the patch some testing this week.  (This
> one even has a JMicron controller, but not an IOMMU.)
> 
Hi Stefan, did you ever get around to testing the patch? It doesn't seem
to have made it into any trees or percolated up to mainline yet.

-- 
Hector Martin "marcan" (marcan@marcan.st)
Public Key: https://mrcn.st/pub



