Message-ID: <449BEBFB.60302@s5r6.in-berlin.de>
Date: Fri, 23 Jun 2006 15:26:19 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch 084/200] frv: ieee1394 is borken on frv
References: <200606230904.k5N94Al3005245@shell0.pdx.osdl.net>
In-Reply-To: <200606230904.k5N94Al3005245@shell0.pdx.osdl.net>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: akpm@osdl.org
Cc: scjody@modernduck.com, bcollins@ubuntu.com, dhowells@redhat.com, torvalds@osdl.org, viro@zeniv.linux.org.uk, linux1394-devel@lists.sourceforge.net

On 6/23/2006 11:04 AM, akpm@osdl.org wrote:
> From: Al Viro <viro@zeniv.linux.org.uk>
> 
> The ieee1394 assumes it may make direct use of ->count in the semaphore
> structure.

Thanks for the description. I saw this patch in -mm a while ago and it
seems Al had it since January or so. I didn't see a description back
then, and my inquiry to Al or his response must have been lost in a junk
filter...

> Signed-off-by: Al Viro <viro@zeniv.linux.org.uk>
> Signed-off-by: David Howells <dhowells@redhat.com>
> Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>
> Cc: Ben Collins <bcollins@ubuntu.com>
> Cc: Jody McIntyre <scjody@modernduck.com>
> Signed-off-by: Andrew Morton <akpm@osdl.org>
> ---
> 
>  drivers/ieee1394/Kconfig |    2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff -puN drivers/ieee1394/Kconfig~frv-ieee1394-is-borken-on-frv drivers/ieee1394/Kconfig
> --- a/drivers/ieee1394/Kconfig~frv-ieee1394-is-borken-on-frv
> +++ a/drivers/ieee1394/Kconfig
> @@ -4,7 +4,7 @@ menu "IEEE 1394 (FireWire) support"
>  
>  config IEEE1394
>  	tristate "IEEE 1394 (FireWire) support"
> -	depends on PCI || BROKEN
> +	depends on (PCI || BROKEN) && (BROKEN || !FRV)
>  	select NET
>  	help
>  	  IEEE 1394 describes a high performance serial bus, which is also
> _

I will have a look at the semaphore.count usage RSN. The sole offender
is apparently ieee1394/nodemgr.c::fw_show_ne_tlabels_free(). It merely
shows the value of a sysfs attribute. This function should use the
weight of hpsb_tlabel_pool.pool instead of accessing
hpsb_tlabel_pool.count.count.

BTW, next steps should be to remove PCI dependency from ieee1394/sbp2
(should be easy), then from ieee1394/dma.[ch] (may be hard for me, since
I am unfamiliar with the code and its applications). It is neither
necessary nor desirable that the ieee1394 core driver + eth1394 +
raw1394 + sbp2 depend on PCI.
-- 
Stefan Richter
-=====-=-==- -==- =-==-
http://arcgraph.de/sr/



