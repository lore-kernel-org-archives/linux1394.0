Date: Thu, 26 Mar 2020 13:09:57 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH v3 17/22] media: Kconfig: mode firewire comment to
 firewire/Kconfig
Message-ID: <20200326130957.63299c27@kant>
In-Reply-To: <94f1d3fc3467bf2335a3e286e2c6055bdf7c37d5.1585129041.git.mchehab+huawei@kernel.org>
References: <cover.1585129041.git.mchehab+huawei@kernel.org>
 <94f1d3fc3467bf2335a3e286e2c6055bdf7c37d5.1585129041.git.mchehab+huawei@kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: Linux Media Mailing List <linux-media@vger.kernel.org>, linux1394-devel@lists.sourceforge.net

On Mar 25 Mauro Carvalho Chehab wrote:
> This comment should only be visible if the DVB_FIREDTV
> config will show.
> 
> Signed-off-by: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>

Acked-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

> ---
>  drivers/media/Kconfig          | 2 --
>  drivers/media/firewire/Kconfig | 5 ++++-
>  2 files changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/media/Kconfig b/drivers/media/Kconfig
> index 4fbebb6bda15..ad9636692183 100644
> --- a/drivers/media/Kconfig
> +++ b/drivers/media/Kconfig
> @@ -185,8 +185,6 @@ source "drivers/media/mmc/Kconfig"
>  endif
>  
>  
> -comment "FireWire (IEEE 1394) Adapters"
> -	depends on DVB_CORE && FIREWIRE
>  source "drivers/media/firewire/Kconfig"
>  
>  comment "Media ancillary drivers (tuners, sensors, i2c, spi, frontends)"
> diff --git a/drivers/media/firewire/Kconfig b/drivers/media/firewire/Kconfig
> index e7837da5905b..0c1f326f581f 100644
> --- a/drivers/media/firewire/Kconfig
> +++ b/drivers/media/firewire/Kconfig
> @@ -1,7 +1,9 @@
>  # SPDX-License-Identifier: GPL-2.0-only
> +if DVB_CORE && FIREWIRE
> +comment "FireWire (IEEE 1394) Adapters"
> +
>  config DVB_FIREDTV
>  	tristate "FireDTV and FloppyDTV"
> -	depends on DVB_CORE && FIREWIRE
>  	help
>  	  Support for DVB receivers from Digital Everywhere
>  	  which are connected via IEEE 1394 (FireWire).
> @@ -18,3 +20,4 @@ config DVB_FIREDTV_INPUT
>  	def_bool INPUT = y || (INPUT = m && DVB_FIREDTV = m)
>  
>  endif # DVB_FIREDTV
> +endif # DVB_CORE && FIREWIRE



-- 
Stefan Richter
-======--=-- --== ==-=-
http://arcgraph.de/sr/



