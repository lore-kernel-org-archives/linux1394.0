From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH update] firewire: fw-ohci: shut up false compiler warning
	on PPC32
Date: Fri, 14 Mar 2008 21:55:36 -0400
References: <200803121743.27170.jwilson@redhat.com>
	<47D8679A.10303@s5r6.in-berlin.de>
	<tkrat.662a510489fead33@s5r6.in-berlin.de>
In-Reply-To: <tkrat.662a510489fead33@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200803142155.36268.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Thursday 13 March 2008 07:27:49 pm Stefan Richter wrote:
> Shut up "may be used uninitialised in this function" warnings due to
> PPC32's implementation of dma_alloc_coherent().
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>
> updated to be enqueued after patch
> "firewire: fw-ohci: use dma_alloc_coherent for ar_buffer"

Signed-off-by: Jarod Wilson <jwilson@redhat.com>

-- 
Jarod Wilson
jwilson@redhat.com



