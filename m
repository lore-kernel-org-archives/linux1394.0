Subject: Re: [PATCH] csr1212 vmalloc leak on insmod/rmmod
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20050108012422.GA17451@indigita.com>
References: <20050108012422.GA17451@indigita.com>
Message-Id: <1105678634.7830.83.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 13 21:00:15 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jim Radford <radford@indigita.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This patch and the other two you submitted the same day have been
committed.

On Fri, 2005-01-07 at 17:24 -0800, Jim Radford wrote:
> Dan and Ben,
> 
> This closes a small vmalloc leak on insmod/rmmod.
> 
> Signed-off-by: Jim Radford <radford@indigita.com>
> 
> --- linux-2.6/drivers/ieee1394/config_roms.c.orig	2004-08-13 22:36:16.000000000 -0700
> +++ linux-2.6/drivers/ieee1394/config_roms.c	2005-01-06 12:38:45.000000000 -0800
> @@ -67,9 +67,9 @@
>  	ret = csr1212_associate_keyval(vend_id, text);
>  	csr1212_release_keyval(text);
>  	ret |= csr1212_attach_keyval_to_directory(root, vend_id);
> +	csr1212_release_keyval(vend_id);
>  	if (ret != CSR1212_SUCCESS) {
> -		csr1212_release_keyval(vend_id);
>  		csr1212_destroy_csr(host->csr.rom);
>  		return -ENOMEM;
>  	}
> 
> 
> -------------------------------------------------------
> The SF.Net email is sponsored by: Beat the post-holiday blues
> Get a FREE limited edition SourceForge.net t-shirt from ThinkGeek.
> It's fun and FREE -- well, almost....http://www.thinkgeek.com/sfshirt
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




