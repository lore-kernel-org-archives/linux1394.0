Message-ID: <477632AE.2030205@s5r6.in-berlin.de>
Date: Sat, 29 Dec 2007 12:42:38 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 05/12] ieee1394 : Use mutex instead of semaphore in driver
	core
References: <20071229010939.GF2883@darkstar.te-china.tietoenator.com>
In-Reply-To: <20071229010939.GF2883@darkstar.te-china.tietoenator.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dave Young <hidave.darkstar@gmail.com>
Cc: krh@redhat.com, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Dave Young wrote:
> --- linux/drivers/ieee1394/nodemgr.c	2007-12-28 10:11:14.000000000 +0800
> +++ linux.new/drivers/ieee1394/nodemgr.c	2007-12-28 10:16:59.000000000 +0800
> @@ -18,8 +18,8 @@
>  #include <linux/moduleparam.h>
>  #include <linux/mutex.h>
>  #include <linux/freezer.h>
> +#include <linux/mutex.h>
>  #include <asm/atomic.h>
> -#include <asm/semaphore.h>

linux/mutex.h would be included twice.

ACK to the rest of this part of the series.
-- 
Stefan Richter
-=====-=-=== ==-- ===-=
http://arcgraph.de/sr/



