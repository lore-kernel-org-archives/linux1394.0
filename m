Message-ID: <45007B8C.5090002@s5r6.in-berlin.de>
Date: Thu, 07 Sep 2006 22:05:32 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: set power state of firewire host during suspend
References: <20060905081426.GA4105@elf.ucw.cz>
In-Reply-To: <20060905081426.GA4105@elf.ucw.cz>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pavel Machek <pavel@ucw.cz>
Cc: scjody@modernduck.com, Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net, bcollins@debian.org, kernel list <linux-kernel@vger.kernel.org>

Pavel Machek wrote:
> Put firewire host controller in PCI Dx state for system suspend.
> (I was not able to measure any power savings, but it sounds like right
> thing to do, anyway.)
> 
> Signed-off-by: Pavel Machek <pavel@suse.cz>
[...]
> --- a/drivers/ieee1394/ohci1394.c
> +++ b/drivers/ieee1394/ohci1394.c
> @@ -3565,6 +3565,7 @@ static int ohci1394_pci_suspend (struct 
>  	}
>  #endif
>  
> +	pci_set_power_state(pdev, pci_choose_state(pdev, state));
>  	return 0;
>  }

The order with existing PPC_PMAC code needs to be swapped. And the
resume hook should set the power state too, right? I will post an update
patch soon.
-- 
Stefan Richter
-=====-=-==- =--= --===
http://arcgraph.de/sr/



