Date: Wed, 26 Mar 2008 17:53:46 -0400 (EDT)
From: "Robert P. J. Day" <rpjday@crashcourse.ca>
Subject: Re: [PATCH] IEEE1394: Replace deprecated kobject_set_name() with
	kobject_rename().
In-Reply-To: <alpine.LFD.1.00.0803260608260.4390@localhost.localdomain>
Message-ID: <alpine.LFD.1.00.0803261753240.15088@localhost.localdomain>
References: <alpine.LFD.1.00.0803260608260.4390@localhost.localdomain>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Wed, 26 Mar 2008, Robert P. J. Day wrote:

>
> Signed-off-by: Robert P. J. Day <rpjday@crashcourse.ca>
>
> ---
>
>   AFAICT, this should be a simple replacement to use the newer
> kobject_rename().
>
>   compile tested on x86.
>
>
>  drivers/ieee1394/dv1394.c    |    2 +-
>  drivers/ieee1394/raw1394.c   |    2 +-
>  drivers/ieee1394/video1394.c |    2 +-
>  3 files changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/ieee1394/dv1394.c b/drivers/ieee1394/dv1394.c
> index 6572211..0fdd498 100644
> --- a/drivers/ieee1394/dv1394.c
> +++ b/drivers/ieee1394/dv1394.c
> @@ -2568,7 +2568,7 @@ static int __init dv1394_init_module(void)
>
>  	cdev_init(&dv1394_cdev, &dv1394_fops);
>  	dv1394_cdev.owner = THIS_MODULE;
> -	kobject_set_name(&dv1394_cdev.kobj, "dv1394");
> +	kobject_rename(&dv1394_cdev.kobj, "dv1394");
>  	ret = cdev_add(&dv1394_cdev, IEEE1394_DV1394_DEV, 16);
>  	if (ret) {
>  		printk(KERN_ERR "dv1394: unable to register character device\n");
> diff --git a/drivers/ieee1394/raw1394.c b/drivers/ieee1394/raw1394.c
> index 37e7e10..787b168 100644
> --- a/drivers/ieee1394/raw1394.c
> +++ b/drivers/ieee1394/raw1394.c
> @@ -3004,7 +3004,7 @@ static int __init init_raw1394(void)
>
>  	cdev_init(&raw1394_cdev, &raw1394_fops);
>  	raw1394_cdev.owner = THIS_MODULE;
> -	kobject_set_name(&raw1394_cdev.kobj, RAW1394_DEVICE_NAME);
> +	kobject_rename(&raw1394_cdev.kobj, RAW1394_DEVICE_NAME);
>  	ret = cdev_add(&raw1394_cdev, IEEE1394_RAW1394_DEV, 1);
>  	if (ret) {
>  		HPSB_ERR("raw1394 failed to register minor device block");
> diff --git a/drivers/ieee1394/video1394.c b/drivers/ieee1394/video1394.c
> index bd28adf..8116dee 100644
> --- a/drivers/ieee1394/video1394.c
> +++ b/drivers/ieee1394/video1394.c
> @@ -1504,7 +1504,7 @@ static int __init video1394_init_module (void)
>
>  	cdev_init(&video1394_cdev, &video1394_fops);
>  	video1394_cdev.owner = THIS_MODULE;
> -	kobject_set_name(&video1394_cdev.kobj, VIDEO1394_DRIVER_NAME);
> +	kobject_rename(&video1394_cdev.kobj, VIDEO1394_DRIVER_NAME);
>  	ret = cdev_add(&video1394_cdev, IEEE1394_VIDEO1394_DEV, 16);
>  	if (ret) {
>  		PRINT_G(KERN_ERR, "video1394: unable to get minor device block");
>

whoops, that patch might not be correct, best to just toss it for now,
sorry.

rday
--

========================================================================
Robert P. J. Day
Linux Consulting, Training and Annoying Kernel Pedantry:
    Have classroom, will lecture.

http://crashcourse.ca                          Waterloo, Ontario, CANADA
========================================================================



