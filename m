Date: Sun, 5 Oct 2008 10:51:15 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [patch] firewire: convert client_list_lock to mutex
In-Reply-To: <tkrat.b4f417fda9eba62e@s5r6.in-berlin.de>
Message-ID: <tkrat.b2761814c1638653@s5r6.in-berlin.de>
References: <20081003151904.GA5989@redhat.com>
	<tkrat.d5ca2fa337486e23@s5r6.in-berlin.de>
	<tkrat.b4f417fda9eba62e@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> --- linux.orig/drivers/firewire/fw-cdev.c
> +++ linux/drivers/firewire/fw-cdev.c
> @@ -24,8 +24,10 @@
>  #include <linux/errno.h>
>  #include <linux/device.h>
>  #include <linux/vmalloc.h>
> +#include <linux/mutex.h>
>  #include <linux/poll.h>
>  #include <linux/preempt.h>
> +#include <linux/spinlock.h>
>  #include <linux/time.h>
>  #include <linux/spinlock.h>
>  #include <linux/delay.h>

Should be

@@ -24,6 +24,7 @@
 #include <linux/errno.h>
 #include <linux/device.h>
 #include <linux/vmalloc.h>
+#include <linux/mutex.h>
 #include <linux/poll.h>
 #include <linux/preempt.h>
 #include <linux/time.h>

-- 
Stefan Richter
-=====-==--- =-=- --=-=
http://arcgraph.de/sr/




