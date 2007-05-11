Message-ID: <4644CC20.5080001@s5r6.in-berlin.de>
Date: Fri, 11 May 2007 22:03:44 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch 3/3] Use menuconfig objects II - IEEE1394
References: <200705110543.l4B5hclt007510@shell0.pdx.osdl.net>
In-Reply-To: <200705110543.l4B5hclt007510@shell0.pdx.osdl.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jan Engelhardt <jengelh@gmx.de>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net

akpm@linux-foundation.org wrote:
> From: Jan Engelhardt <jengelh@localhost>
> 
> Make a "menuconfig" out of the Kconfig objects "menu, ..., endmenu",
> so that the user can disable all the options in that menu at once
> instead of having to disable each option separately.
> 
> Follows Stefan's suggestion as per http://lkml.org/lkml/2007/4/28/108
> 
> Signed-off-by: Jan Engelhardt <jengelh@gmx.de>
> Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> ---
> 
>  drivers/ieee1394/Kconfig |    8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff -puN drivers/ieee1394/Kconfig~use-menuconfig-objects-ii-ieee1394 drivers/ieee1394/Kconfig
> --- a/drivers/ieee1394/Kconfig~use-menuconfig-objects-ii-ieee1394
> +++ a/drivers/ieee1394/Kconfig
> @@ -1,5 +1,9 @@
> -menu "IEEE 1394 (FireWire) support"
> +menuconfig IEEE1394_SUPPORT
> +	bool "IEEE 1394 (FireWire) support"
>  	depends on PCI || BROKEN
> +	default y
> +
> +if IEEE1394_SUPPORT
>  
>  source "drivers/firewire/Kconfig"
>  
> @@ -147,4 +151,4 @@ config IEEE1394_RAWIO
>  	  To compile this driver as a module, say M here: the module will be
>  	  called raw1394.
>  
> -endmenu
> +endif # IEEE1394_SUPPORT
> _


Committed to linux1394-2.6.git.

I am still not satisfied with the usability of this change though, now
that the IEEE 1394 menu contains options for two stacks.  I will try to
improve upon this.  Maybe something like this:


menuconfig IEEE1394_SUPPORT
	tristate "IEEE 1394 (FireWire)"

if IEEE1394_SUPPORT

choice
	prompt "IEEE 1394 driver stack"

config IEEE1394_JUJU
	bool "The new one"
	depends on EXPERIMENTAL
	help
	  It's all new.

config IEEE1394_LINUX1394
	bool "The old one"
	depends on PCI || BROKEN
	help
	  What you know and love.  (Don't you?)

config BOTH
	bool "Both"
	depends on EXPERIMENTAL && (PCI || BROKEN)
	help
	  Can't decide?
	  Then you can have both.  Don't trick yourself though.

endchoice

if IEEE1394_JUJU

# to be included from drivers/firewire
config FIREWIRE
	tristate
	default IEEE1394_SUPPORT

comment "Options for the new stack"
	depends on IEEE1394_LINUX1394

# fw-ohci and fw-sbp2 follow

endif # IEEE1394_JUJU

if IEEE1394_LINUX1394

config IEEE1394
	tristate
	default IEEE1394_SUPPORT

comment "Options for the old stack"
	depends on IEEE1394_JUJU

# debug option, pcilynx, ohci1394, sbp2, etc. follow

endif # IEEE1394_LINUX1394

endif # IEEE1394_SUPPORT

-- 
Stefan Richter
-=====-=-=== -=-= -=-==
http://arcgraph.de/sr/



