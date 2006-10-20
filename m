Message-ID: <45391CC1.909@s5r6.in-berlin.de>
Date: Fri, 20 Oct 2006 21:00:17 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] video1394: remove BKL contention
References: <20061020135601.49CAA7B40A0@zog.reactivated.net>
In-Reply-To: <20061020135601.49CAA7B40A0@zog.reactivated.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Drake <ddrake@brontes3d.com>
Cc: linux1394-devel@lists.sourceforge.net

Daniel Drake wrote:
> video1394 does not need to take the BKL. The data structures shared between
> file_operations and interrupts are already protected through context-specific
> spinlocks.

Committed to linux1394-2.6.git with...

[...]
> -static int __video1394_ioctl(struct file *file,
> -			     unsigned int cmd, unsigned long arg)
> +static long video1394_ioctl(struct file *file,
> +			   unsigned int cmd, unsigned long arg)
[...]

...one space added here. ^  :-)
-- 
Stefan Richter
-=====-=-==- =-=- =-=--
http://arcgraph.de/sr/



