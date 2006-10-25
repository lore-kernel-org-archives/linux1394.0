Message-ID: <453F08A0.9040506@s5r6.in-berlin.de>
Date: Wed, 25 Oct 2006 08:48:00 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: pci_set_power_state() failure and breaking suspend
References: <1161672898.10524.596.camel@localhost.localdomain>
	<1161675611.10524.598.camel@localhost.localdomain>
	<tkrat.1b479115136413cf@s5r6.in-berlin.de>
In-Reply-To: <tkrat.1b479115136413cf@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Benjamin Herrenschmidt <benh@kernel.crashing.org>
Cc: linuxppc-dev list <linuxppc-dev@ozlabs.org>, linux1394-devel@lists.sourceforge.net, Linux Kernel list <linux-kernel@vger.kernel.org>, Greg KH <greg@kroah.com>

I wrote:
> +		printk(KERN_DEBUG "pci_set_power_state failed %d\n", err);
                                                  ...with... ^
-- 
Stefan Richter
-=====-=-==- =-=- ==--=
http://arcgraph.de/sr/



