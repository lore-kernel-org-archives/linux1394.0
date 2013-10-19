Date: Sat, 19 Oct 2013 13:03:46 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [patch] firewire: info leak in ioctl_get_info()
Message-ID: <20131019130346.5f8ad3a5@stein>
In-Reply-To: <52625DDE.8010802@ladisch.de>
References: <20131019091020.GE9312@longonot.mountain>
	<52625DDE.8010802@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Carpenter <dan.carpenter@oracle.com>
Cc: kernel-janitors@vger.kernel.org, linux1394-devel@lists.sourceforge.net

On Oct 19 Clemens Ladisch wrote:
> Dan Carpenter wrote:
> > There is a 4 byte hole in the bus_reset struct at the end of the struct
> > after ->generation.
> 
> queue_bus_reset_event() uses kzalloc(), and ioctl_get_info() does not copy
> the hole.

Yep.  In other words, the ioctl_get_info() information leak has been
fixed by commit 790198f74c9d "firewire: cdev: fix user memory corruption
(i386 userland on amd64 kernel)".  Its subject doesn't say so, but the
changelog does.
-- 
Stefan Richter
-=====-===-= =-=- =--==
http://arcgraph.de/sr/



