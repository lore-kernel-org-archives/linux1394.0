Message-ID: <46C01284.4060608@s5r6.in-berlin.de>
Date: Mon, 13 Aug 2007 10:12:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] [244/2many] MAINTAINERS - IEEE 1394 SUBSYSTEM
References: <46bffa48.AcyjF9YPK9VTFwNb%joe@perches.com>
In-Reply-To: <46bffa48.AcyjF9YPK9VTFwNb%joe@perches.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: joe@perches.com
Cc: akpm@linux-foundation.org, linux1394-devel@lists.sourceforge.net, torvalds@linux-foundation.org, linux-kernel@vger.kernel.org, ben.collins@ubuntu.com

joe@perches.com wrote:
> Add file pattern to MAINTAINER entry
> 
> Signed-off-by: Joe Perches <joe@perches.com>
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 2063c0f..26c460a 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -2312,6 +2312,7 @@ L:	linux1394-devel@lists.sourceforge.net
>  W:	http://www.linux1394.org/
>  T:	git kernel.org:/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git
>  S:	Maintained
> +F:	drivers/ieee/1394/

Wrong path.
+F:	drivers/ieee1394/

>  
>  IEEE 1394 RAW I/O DRIVER (raw1394)
>  P:	Dan Dennedy



-- 
Stefan Richter
-=====-=-=== =--- -==-=
http://arcgraph.de/sr/



