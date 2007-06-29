Subject: Re: call request_irq before or after hardware initialization?
From: Arjan van de Ven <arjan@infradead.org>
In-Reply-To: <46855F19.5080900@ampex.com>
References: <tkrat.78aa27c59575fdc3@s5r6.in-berlin.de>
	<46855F19.5080900@ampex.com>
Date: Fri, 29 Jun 2007 13:23:07 -0700
Message-Id: <1183148587.2642.5.camel@laptopd505.fenrus.org>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Li Juen Hwang <lwen@ampex.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Fri, 2007-06-29 at 12:35 -0700, Li Juen Hwang wrote:
> 
> Hi,
> 
>     Most 1394 drivers on Linux, ohci1394 for instance, calls 
> request_irq() before
>     initializing/enabling hardware chip. I'd like to reverse the order 
> so that driver
>     can exit the kernel without calling free_irq() if hardware failed. 
> Is that ok?
>     will it cause side effect? Thanks.

well you have to be able to handle interrupts the moment the hardware
will generate them... so the request_irq has to happen before that
point.





