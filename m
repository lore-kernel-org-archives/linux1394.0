From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [patch 2/2] drivers/char/ieee1394/*: convert to pci_register_driver
Message-ID: <20050307202643.GY1111@conscoop.ottawa.on.ca>
References: <20050306104256.D181D1F203@trashy.coderock.org>
Mime-Version: 1.0
In-Reply-To: <20050306104256.D181D1F203@trashy.coderock.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  7 12:28:25 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: domen@coderock.org
Cc: bcollins@debian.org, linux1394-devel@lists.sourceforge.net, c.lucas@ifrance.com

On Sun, Mar 06, 2005 at 11:42:56AM +0100, domen@coderock.org wrote:
> 
> convert from pci_module_init to pci_register_driver
> 

Thanks, applied.

Jody

> Signed-off-by: Christophe Lucas <c.lucas@ifrance.com>
> Signed-off-by: Domen Puncer <domen@coderock.org>
> ---
> 
> 
>  kj-domen/drivers/ieee1394/ohci1394.c |    2 +-
>  kj-domen/drivers/ieee1394/pcilynx.c  |    2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff -puN drivers/ieee1394/ohci1394.c~pci_register_driver-drivers_ieee1394 drivers/ieee1394/ohci1394.c
> --- kj/drivers/ieee1394/ohci1394.c~pci_register_driver-drivers_ieee1394	2005-03-05 16:12:21.000000000 +0100
> +++ kj-domen/drivers/ieee1394/ohci1394.c	2005-03-05 16:12:21.000000000 +0100
> @@ -3676,7 +3676,7 @@ static void __exit ohci1394_cleanup (voi
>  
>  static int __init ohci1394_init(void)
>  {
> -	return pci_module_init(&ohci1394_pci_driver);
> +	return pci_register_driver(&ohci1394_pci_driver);
>  }
>  
>  module_init(ohci1394_init);
> diff -puN drivers/ieee1394/pcilynx.c~pci_register_driver-drivers_ieee1394 drivers/ieee1394/pcilynx.c
> --- kj/drivers/ieee1394/pcilynx.c~pci_register_driver-drivers_ieee1394	2005-03-05 16:12:21.000000000 +0100
> +++ kj-domen/drivers/ieee1394/pcilynx.c	2005-03-05 16:12:21.000000000 +0100
> @@ -1938,7 +1938,7 @@ static int __init pcilynx_init(void)
>          }
>  #endif
>  
> -        ret = pci_module_init(&lynx_pci_driver);
> +        ret = pci_register_driver(&lynx_pci_driver);
>          if (ret < 0) {
>                  PRINT_G(KERN_ERR, "PCI module init failed");
>                  goto free_char_dev;
> _
> 
> 
> -------------------------------------------------------
> SF email is sponsored by - The IT Product Guide
> Read honest & candid reviews on hundreds of IT Products from real users.
> Discover which products truly live up to the hype. Start reading now.
> http://ads.osdn.com/?ad_id=6595&alloc_id=14396&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



