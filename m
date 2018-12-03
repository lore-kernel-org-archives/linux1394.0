Date: Mon, 3 Dec 2018 18:51:46 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH v4 resend] firewire: Remove depends on HAS_DMA in case
 of platform dependency
Message-ID: <20181203185146.71a01d85@kant>
In-Reply-To: <20181203122712.12751-1-geert@linux-m68k.org>
References: <20181203122712.12751-1-geert@linux-m68k.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Dec 03 Geert Uytterhoeven wrote:
> Remove dependencies on HAS_DMA where a Kconfig symbol depends on another
> symbol that implies HAS_DMA, and, optionally, on "|| COMPILE_TEST".
> In most cases this other symbol is an architecture or platform specific
> symbol, or PCI.
> 
> Generic symbols and drivers without platform dependencies keep their
> dependencies on HAS_DMA, to prevent compiling subsystems or drivers that
> cannot work anyway.
> 
> This simplifies the dependencies, and allows to improve compile-testing.
> 
> Signed-off-by: Geert Uytterhoeven <geert@linux-m68k.org>
> Reviewed-by: Mark Brown <broonie@kernel.org>
> Acked-by: Robin Murphy <robin.murphy@arm.com>

Thanks for resending.  Applied to linux1394.git #for-next.

> ---
> v4:
>   - Rebase to v4.18-rc1 (applies to next-20180622, too),
> 
> v3:
>   - Rebase to v4.17-rc1,
> 
> v2:
>   - Add Reviewed-by, Acked-by,
>   - Drop RFC state,
>   - Split per subsystem.
> ---
>  drivers/firewire/Kconfig | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/drivers/firewire/Kconfig b/drivers/firewire/Kconfig
> index 145974f9662b63e6..4199849e37585181 100644
> --- a/drivers/firewire/Kconfig
> +++ b/drivers/firewire/Kconfig
> @@ -1,5 +1,4 @@
>  menu "IEEE 1394 (FireWire) support"
> -	depends on HAS_DMA
>  	depends on PCI || COMPILE_TEST
>  	# firewire-core does not depend on PCI but is
>  	# not useful without PCI controller driver

-- 
Stefan Richter
-======---=- ==-- ---==
http://arcgraph.de/sr/



