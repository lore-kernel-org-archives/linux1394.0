Date: Thu, 3 May 2007 09:10:11 +0100
From: Christoph Hellwig <hch@infradead.org>
Subject: Re: [PATCH 6/6] firewire: add it all to kbuild
Message-ID: <20070503081011.GD23000@infradead.org>
References: <20070502090007.GA28174@infradead.org>
	<tkrat.087ee29add656926@s5r6.in-berlin.de>
	<tkrat.350cb4dfe522266e@s5r6.in-berlin.de>
	<tkrat.65aea95f1451c211@s5r6.in-berlin.de>
	<tkrat.2aa3f3ac11a3d60d@s5r6.in-berlin.de>
	<tkrat.a41f7f10d21d3cc4@s5r6.in-berlin.de>
	<tkrat.c82a1d775d989371@s5r6.in-berlin.de>
	<tkrat.abd13e310a4516c7@s5r6.in-berlin.de>
	<20070502194442.GE1248@infradead.org>
	<46391834.2050209@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <46391834.2050209@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kristian H??gsberg <krh@redhat.com>, linux-kernel@vger.kernel.org, Christoph Hellwig <hch@infradead.org>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>, Linus Torvalds <torvalds@linux-foundation.org>

On Thu, May 03, 2007 at 01:01:08AM +0200, Stefan Richter wrote:
> Christoph Hellwig wrote:
> >> +fw-core-objs := fw-card.o fw-topology.o fw-transaction.o fw-iso.o \
> >> +	fw-device.o fw-cdev.o
> > 
> > fw-core-y += ..
> > 
> 
> Like such?

Exactly.

> --- linux.orig/drivers/usb/core/Makefile
> +++ linux/drivers/usb/core/Makefile
> @@ -2,17 +2,12 @@
>  # Makefile for USB Core files and filesystem
>  #
> 
> -usbcore-objs	:= usb.o hub.o hcd.o urb.o message.o driver.o \
> +usbcore-y	+= usb.o hub.o hcd.o urb.o message.o driver.o \
>  			config.o file.o buffer.o sysfs.o endpoint.o \
>  			devio.o notify.o generic.o quirks.o
> 
> -ifeq ($(CONFIG_PCI),y)
> -	usbcore-objs	+= hcd-pci.o
> -endif
> -
> -ifeq ($(CONFIG_USB_DEVICEFS),y)
> -	usbcore-objs	+= inode.o devices.o
> -endif
> +usbcore-$(CONFIG_PCI)		+= hcd-pci.o
> +usbcore-$(CONFIG_USB_DEVICEFS)	+= inode.o devices.o
> 
>  obj-$(CONFIG_USB)	+= usbcore.o



