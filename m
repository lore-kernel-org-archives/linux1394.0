Message-ID: <493A79FE.1050403@s5r6.in-berlin.de>
Date: Sat, 06 Dec 2008 14:11:26 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ohci1394: "irq 19: nobody cared" during resume from suspend to ram
References: <200812061316.38460.elendil@planet.nl>
In-Reply-To: <200812061316.38460.elendil@planet.nl>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Frans Pop <elendil@planet.nl>
Cc: "Rafael J. Wysocki" <rjw@sisk.pl>, linux1394-devel@lists.sourceforge.net, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>

Frans Pop wrote:
> [<ffffffffa00ee981>] (ohci_irq_handler+0x0/0x7e9 [ohci1394])
> Disabling IRQ #19
...
> So I naively tried the following patch:
> 
> diff --git a/drivers/firewire/fw-ohci.c b/drivers/firewire/fw-ohci.c

drivers/ieee1394/ohci1394.c and drivers/firewire/fw-ohci.c are different
beasts.  Your dmesg shows the former to be active.  Please check.
-- 
Stefan Richter
-=====-==--- ==-- --==-
http://arcgraph.de/sr/



