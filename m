From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH] firewire: fw-ohci: plug dma memory leak in AR handler
Date: Wed, 26 Mar 2008 22:17:29 -0400
References: <200803251647.16227.jwilson@redhat.com>
	<200803261737.30717.jwilson@redhat.com>
	<47EAE683.7010500@s5r6.in-berlin.de>
In-Reply-To: <47EAE683.7010500@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200803262217.29064.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Wednesday 26 March 2008 08:12:51 pm Stefan Richter wrote:
> Jarod Wilson wrote:
> > So as it turns out, while this is indeed a leak that needs to be plugged,
> > it does NOT remedy the 'out of iommu space' issue, it just delays it a
> > while longer. Still working on tracing the root cause of the memory
> > exhaustion.
>
> Do you want to change the wording of the patch description before I
> submit it upstream?

Yeah, I'll whip something up in just a sec and get it out the door...

-- 
Jarod Wilson
jwilson@redhat.com



