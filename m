Message-ID: <4545256A.40802@s5r6.in-berlin.de>
Date: Sun, 29 Oct 2006 23:04:26 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] drivers/ieee1394/*: use kmemdup()
References: <20061029201340.GE4900@martell.zuzino.mipt.ru>
In-Reply-To: <20061029201340.GE4900@martell.zuzino.mipt.ru>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexey Dobriyan <adobriyan@gmail.com>
Cc: Andrew Morton <akpm@osdl.org>, Eric Sesterhenn <snakebyte@gmx.de>, linux1394-devel@lists.sourceforge.net

Alexey Dobriyan wrote:
> From: Eric Sesterhenn <snakebyte@gmx.de>
...
> -					ud_child = kmalloc(sizeof(*ud_child), GFP_KERNEL);
> +					ud_child = kmemdup(ud, sizeof(*ud_child), GFP_KERNEL);
>  					if (!ud_child)
>  						goto unit_directory_error;
> -					memcpy(ud_child, ud, sizeof(*ud_child));
...
> -		i2c_ad = kmalloc(sizeof(*i2c_ad), SLAB_KERNEL);
> +		i2c_ad = kmemdup(&bit_ops, sizeof(*i2c_ad), SLAB_KERNEL);
>          	if (!i2c_ad) FAIL("failed to allocate I2C adapter memory");
>  
> -		memcpy(i2c_ad, &bit_ops, sizeof(struct i2c_adapter));
...

Committed to linux1394-2.6.git.
-- 
Stefan Richter
-=====-=-==- =-=- ===-=
http://arcgraph.de/sr/



