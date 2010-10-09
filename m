Message-ID: <4CB0F28A.6090405@s5r6.in-berlin.de>
Date: Sun, 10 Oct 2010 00:54:02 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/2] ieee1394: move init_ohci1394_dma to drivers/firewire/
References: <tkrat.a80c49c9cfb3380e@s5r6.in-berlin.de>
In-Reply-To: <tkrat.a80c49c9cfb3380e@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Stefan Richter wrote:
> Additional changes:
>   - add some #include directives
>   - adjust to use firewire/ohci.h instead of ieee1394/ohci1394.h,
>     replace struct ti_ohci by a minimal struct ohci,
[...]
> +struct ohci {
> +	struct pci_dev *dev;
> +	void __iomem *registers;
> +};

The dev member is actually unused to.  I'll remove it but keep the now rather
useless struct ohci so that the code stays similar to ohci.c.
-- 
Stefan Richter
-=====-==-=- =-=- -=-=-
http://arcgraph.de/sr/



