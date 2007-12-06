Message-ID: <47584C15.7010405@s5r6.in-berlin.de>
Date: Thu, 06 Dec 2007 20:23:01 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [feedback discussion] Early boot debugging via FireWire
	(ohci1394_dma=early)
References: <200702101242.48467.ak@suse.de>
	<45CDCDCD.5000609@s5r6.in-berlin.de>
	<alpine.DEB.0.9999.0712040426100.3769@vic.ffii.org>
	<4755D186.20204@s5r6.in-berlin.de>
	<4755D612.1090103@s5r6.in-berlin.de>
	<4755D757.7060002@s5r6.in-berlin.de>
	<alpine.LNX.0.9999-openSUSE-1.0712061732280.21849@jbgna.fhfr.qr>
In-Reply-To: <alpine.LNX.0.9999-openSUSE-1.0712061732280.21849@jbgna.fhfr.qr>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bernhard Kaindl <bk@suse.de>
Cc: Bernhard Kaindl <bkaindl@ffii.org>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Bernhard Kaindl wrote:
> linux-2.6.24-rc4/drivers/Makefile:
...
> -obj-$(CONFIG_IEEE1394)        += ieee1394/
> +obj-y                += ieee1394/
...
> The reason for adding it was that drivers/ieee1394/init_ohci1394_dma.c
> does not get compiled if CONFIG_IEEE1394 is not set, but it's not really
> depeding on CONFIG_IEEE1394 being set.

>>>From what I gather from e.g. drivers/usb/Makefile, you could do it also
this way:

 obj-$(CONFIG_IEEE1394)		+= ieee1394/
+obj-$(CONFIG_PROVIDE_OHCI1394_DMA_INIT) += ieee1394/

-- 
Stefan Richter
-=====-=-=== ==-- --==-
http://arcgraph.de/sr/



