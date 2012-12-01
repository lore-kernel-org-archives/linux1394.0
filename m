Date: Sat, 1 Dec 2012 13:49:21 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 1/3] staging/fwserial: Refine Kconfig help text
Message-ID: <20121201134921.61a9c779@stein>
In-Reply-To: <1354132284-3268-2-git-send-email-peter@hurleysoftware.com>
References: <1354132284-3268-1-git-send-email-peter@hurleysoftware.com>
	<1354132284-3268-2-git-send-email-peter@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux1394-devel@lists.sourceforge.net

On Nov 28 Peter Hurley wrote:
> Users should be informed upfront that this is a Linux-only affair
> currently.
> 
> Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
> ---
>  drivers/staging/fwserial/Kconfig | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/staging/fwserial/Kconfig b/drivers/staging/fwserial/Kconfig
> index 580406c..b2f8331 100644
> --- a/drivers/staging/fwserial/Kconfig
> +++ b/drivers/staging/fwserial/Kconfig
> @@ -3,7 +3,9 @@ config FIREWIRE_SERIAL
>         depends on FIREWIRE
>         help
>            This enables TTY over IEEE 1394, providing high-speed serial
> -	  connectivity to cabled peers.
> +	  connectivity to cabled peers. This driver implements a
> +	  ad-hoc transport protocol and is currently limited to
> +	  Linux-to-Linux communication.
>  
>  	  To compile this driver as a module, say M here:  the module will
>  	  be called firewire-serial.

Since you asked for it,
Acked-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

But as long as you only patch drivers/staging/, you don't need acks from
me; and I am more interested in doing an actual review when the driver is
proposed to be promoted from staging to the kernel proper.
-- 
Stefan Richter
-=====-===-- ==-- ----=
http://arcgraph.de/sr/



