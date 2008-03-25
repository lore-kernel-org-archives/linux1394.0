Message-ID: <47E97CC3.9050803@s5r6.in-berlin.de>
Date: Tue, 25 Mar 2008 23:29:23 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: plug dma memory leak in AR handler
References: <200803251647.16227.jwilson@redhat.com>
In-Reply-To: <200803251647.16227.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Jarod Wilson wrote:
> Just need to make sure we're freeing the correct memory

That would be a plus.  :-)

> Probably something we ought to sneak into 2.6.25 if its still doable...

Looks good and initial testing here is fine.  I don't have a board with 
IOMMU though.  Will look over it once more tomorrow, then submit it.
-- 
Stefan Richter
-=====-==--- --== ==--=
http://arcgraph.de/sr/



