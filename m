Message-ID: <44FD5342.1040207@s5r6.in-berlin.de>
Date: Tue, 05 Sep 2006 12:36:50 +0200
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
> --- a/drivers/ieee1394/ohci1394.c
> +++ b/drivers/ieee1394/ohci1394.c
> @@ -3565,6 +3565,7 @@ static int ohci1394_pci_suspend (struct 
>  	}
>  #endif
>  
> +	pci_set_power_state(pdev, pci_choose_state(pdev, state));
>  	return 0;
>  }
>  
> 

Does this work on PPC_PMAC? Note the platform code before #endif.
http://www.linux-m32r.org/lxr/http/source/drivers/ieee1394/ohci1394.c?v=2.6.18-rc5-mm1#L3554
-- 
Stefan Richter
-=====-=-==- =--= --=-=
http://arcgraph.de/sr/



