Date: Sat, 19 Oct 2013 14:08:02 +0300
From: Dan Carpenter <dan.carpenter@oracle.com>
Subject: Re: [patch] firewire: info leak in ioctl_get_info()
Message-ID: <20131019110802.GM11731@mwanda>
References: <20131019091020.GE9312@longonot.mountain>
	<52625DDE.8010802@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <52625DDE.8010802@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: kernel-janitors@vger.kernel.org, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Sat, Oct 19, 2013 at 12:24:30PM +0200, Clemens Ladisch wrote:
> Dan Carpenter wrote:
> > There is a 4 byte hole in the bus_reset struct at the end of the struct
> > after ->generation.
> 
> queue_bus_reset_event() uses kzalloc(), and ioctl_get_info() does not copy
> the hole.
> 

Gar...  Sorry you are right.  I appologize for that.

regards,
dan carpenter




