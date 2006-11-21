From: Dan Dennedy <dan@dennedy.org>
Subject: Re: [PATCH update] ieee1394: dv1394: schedule for feature removal
Date: Mon, 20 Nov 2006 18:07:01 -0800
References: <4551ECE4.2050003@s5r6.in-berlin.de>
	<tkrat.9b55ae301e031dec@s5r6.in-berlin.de>
	<tkrat.a5272c3038ab4dff@s5r6.in-berlin.de>
In-Reply-To: <tkrat.a5272c3038ab4dff@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200611201807.01688.dan@dennedy.org>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net, Damien Douxchamps <damien@douxchamps.net>, libdc1394-devel@lists.sourceforge.net

Signed-off-by: Dan Dennedy <dan@dennedy.org>

On Sunday 19 November 2006 3:07 pm, Stefan Richter wrote:
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>
> Update:  defer to June 2007, mention ffmpeg, xine, dvgrab2
>
>  Documentation/feature-removal-schedule.txt |   11 +++++++++++
>  drivers/ieee1394/Kconfig                   |   13 ++++---------
>  drivers/ieee1394/dv1394.c                  |    4 ++++
>  3 files changed, 19 insertions(+), 9 deletions(-)
>
> Index: linux/Documentation/feature-removal-schedule.txt
> ===================================================================
> --- linux.orig/Documentation/feature-removal-schedule.txt	2006-11-11
> 17:00:35.000000000 +0100 +++
> linux/Documentation/feature-removal-schedule.txt	2006-11-11
> 18:40:08.000000000 +0100 @@ -39,6 +39,17 @@ Who:	Dan Dennedy
> <dan@dennedy.org>, Stef
>
>  ---------------------------
>
> +What:	dv1394 driver (CONFIG_IEEE1394_DV1394)
> +When:	June 2007
> +Why:	Replaced by raw1394 + userspace libraries, notably libiec61883.  This
> +	shift of application support has been indicated on www.linux1394.org
> +	and developers' mailinglists for quite some time.  Major applications
> +	have been converted, with the exception of ffmpeg and hence xine.
> +	Piped output of dvgrab2 is a partial equivalent to dv1394.
> +Who:	Dan Dennedy <dan@dennedy.org>, Stefan Richter
> <stefanr@s5r6.in-berlin.de> +
> +---------------------------
> +
>  What:	Video4Linux API 1 ioctls and video_decoder.h from Video devices.
>  When:	December 2006
>  Why:	V4L1 AP1 was replaced by V4L2 API. during migration from 2.4 to 2.6
> Index: linux/drivers/ieee1394/Kconfig
> ===================================================================
> --- linux.orig/drivers/ieee1394/Kconfig	2006-11-11 16:58:34.000000000 +0100
> +++ linux/drivers/ieee1394/Kconfig	2006-11-11 18:39:22.000000000 +0100
> @@ -161,17 +161,12 @@ config IEEE1394_ETH1394
>  	  MCAP, therefore multicast support is significantly limited.
>
>  config IEEE1394_DV1394
> -	tristate "OHCI-DV I/O support"
> +	tristate "OHCI-DV I/O support (deprecated)"
>  	depends on IEEE1394 && IEEE1394_OHCI1394
>  	help
> -	  This driver allows you to transmit and receive DV (digital video)
> -	  streams on an OHCI-1394 card using a simple frame-oriented
> -	  interface.
> -
> -	  The user-space API for dv1394 is documented in dv1394.h.
> -
> -	  To compile this driver as a module, say M here: the
> -	  module will be called dv1394.
> +	  The dv1394 driver will be removed from Linux in a future release.
> +	  Its functionality is now provided by raw1394 together with libraries
> +	  such as libiec61883.
>
>  config IEEE1394_RAWIO
>  	tristate "Raw IEEE1394 I/O support"
> Index: linux/drivers/ieee1394/dv1394.c
> ===================================================================
> --- linux.orig/drivers/ieee1394/dv1394.c	2006-11-11 16:58:34.000000000
> +0100 +++ linux/drivers/ieee1394/dv1394.c	2006-11-11 17:00:35.000000000
> +0100 @@ -2579,6 +2579,10 @@ static int __init dv1394_init_module(voi
>  {
>  	int ret;
>
> +	printk(KERN_WARNING
> +	       "WARNING: The dv1394 driver is unsupported and will be removed "
> +	       "from Linux soon. Use raw1394 instead.\n");
> +
>  	cdev_init(&dv1394_cdev, &dv1394_fops);
>  	dv1394_cdev.owner = THIS_MODULE;
>  	kobject_set_name(&dv1394_cdev.kobj, "dv1394");

-- 
+-DRD-+



