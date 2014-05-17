Date: Sat, 17 May 2014 16:01:07 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: Use COMPILE_TEST for build testing
Message-ID: <20140517160107.0bbf74e3@kant>
In-Reply-To: <20140515152923.195bad68@endymion.delvare>
References: <20140515152923.195bad68@endymion.delvare>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jean Delvare <jdelvare@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

On May 15 Jean Delvare wrote:
> Stop using BROKEN as an alternative dependency for the purpose of
> build testing the firewire core. The newly introduced COMPILE_TEST is
> better suited for that purpose.
> 
> Signed-off-by: Jean Delvare <jdelvare@suse.de>
> Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>

Thanks, committed to linux1394.git.

> ---
>  drivers/firewire/Kconfig |    2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> --- linux-3.15-rc5.orig/drivers/firewire/Kconfig	2014-03-31 05:40:15.000000000 +0200
> +++ linux-3.15-rc5/drivers/firewire/Kconfig	2014-05-15 14:42:11.193067093 +0200
> @@ -1,5 +1,5 @@
>  menu "IEEE 1394 (FireWire) support"
> -	depends on PCI || BROKEN
> +	depends on PCI || COMPILE_TEST
>  	# firewire-core does not depend on PCI but is
>  	# not useful without PCI controller driver
>  
-- 
Stefan Richter
-=====-====- -=-= =---=
http://arcgraph.de/sr/



