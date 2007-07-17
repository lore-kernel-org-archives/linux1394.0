Message-ID: <469C163F.8080107@s5r6.in-berlin.de>
Date: Tue, 17 Jul 2007 03:07:11 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: forgotten dereference...
References: <E1IAAFz-00053t-Tt@ZenIV.linux.org.uk>
In-Reply-To: <E1IAAFz-00053t-Tt@ZenIV.linux.org.uk>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to see:  A fix which already went into mainline.

The sysfs attributes vendor_name_kv and model_name_kv will now be
terminated with \n\0 as intended.

Al Viro wrote at LKML:
> Going through the string and waiting for _pointer_ to become '\0'
> is not what the authors meant...
> 
> Signed-off-by: Al Viro <viro@zeniv.linux.org.uk>
> ---
>  drivers/ieee1394/nodemgr.c |    2 +-
>  1 files changed, 1 insertions(+), 1 deletions(-)
> 
> diff --git a/drivers/ieee1394/nodemgr.c b/drivers/ieee1394/nodemgr.c
> index c4d3d41..51a1206 100644
> --- a/drivers/ieee1394/nodemgr.c
> +++ b/drivers/ieee1394/nodemgr.c
> @@ -283,7 +283,7 @@ static ssize_t fw_show_##class##_##td_kv (struct device *dev, struct device_attr
>  	memcpy(buf,							\
>  	       CSR1212_TEXTUAL_DESCRIPTOR_LEAF_DATA(class->td_kv),	\
>  	       len);							\
> -	while ((buf + len - 1) == '\0')					\
> +	while (buf[len - 1] == '\0')					\
>  		len--;							\
>  	buf[len++] = '\n';						\
>  	buf[len] = '\0';						\

-- 
Stefan Richter
-=====-=-=== -=== =---=
http://arcgraph.de/sr/



