Subject: Re: [PATCH 2/3] raw1394: __copy_from_user check
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <4196D2F8.3020203@gentoo.org>
References: <4196D2F8.3020203@gentoo.org>
Message-Id: <1102395899.6743.44.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec  6 21:12:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Drake <dsd@gentoo.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This patch is covered already by another patch from Jasper Juhl that is
a little better. I will work on merging your other patches after some
testing of a bunch of other patches being applied. I am especially
interested in the udev support for raw1394 :-)

On Sun, 2004-11-14 at 03:37 +0000, Daniel Drake wrote:
> Add a check for the return value of __copy_to_user
> Depends on the previous whitespace fix patch.
> 
> Signed-off-by: Daniel Drake <dsd@gentoo.org>
> plain text document attachment (raw1394-02-check-copy-from-user.patch)
> --- linux/drivers/ieee1394/raw1394.c.orig	2004-11-14 03:02:30.000000000 +0000
> +++ linux/drivers/ieee1394/raw1394.c	2004-11-14 03:12:12.928827600 +0000
> @@ -447,9 +447,12 @@ static ssize_t raw1394_read(struct file 
>  			req->req.error = RAW1394_ERROR_MEMFAULT;
>  		}
>  	}
> -	__copy_to_user(buffer, &req->req, sizeof(req->req));
>  
>  	free_pending_request(req);
> +
> +	if (__copy_to_user(buffer, &req->req, sizeof(req->req)))
> +		return -EFAULT;
> +
>  	return sizeof(struct raw1394_request);
>  }
>  




