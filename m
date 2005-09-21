From: Jody McIntyre <scjody@steamballoon.com>
Subject: Re: [correction] [PATCH 2.6.14-rc1 6/13] ieee1394: trivial optimization
Message-ID: <20050921151028.GK1114@conscoop.ottawa.on.ca>
References: <20050920213135.GC1114@conscoop.ottawa.on.ca> <200509202251.j8KMoxxw026608@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200509202251.j8KMoxxw026608@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 21 08:13:11 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org, dan@dennedy.org

On Wed, Sep 21, 2005 at 12:50:56AM +0200, Stefan Richter wrote:
> ieee1394/nodemgr:
> Skip a superfluous pause that occured when the config ROM of a node was scanned
> unsuccessfully.

Ah, I was wondering if you were going to send that in this time.

Cheers,
Jody

> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> --- linux-2.6.14-rc1.orig/drivers/ieee1394/nodemgr.c	2005-09-13 05:12:09.000000000 +0200
> +++ linux-2.6.14-rc1/drivers/ieee1394/nodemgr.c	2005-09-17 19:19:49.000000000 +0200
> @@ -64,10 +64,10 @@ static int nodemgr_bus_read(struct csr12
>  	struct nodemgr_csr_info *ci = (struct nodemgr_csr_info*)__ci;
>  	int i, ret = 0;
>  
> -	for (i = 0; i < 3; i++) {
> +	for (i = 1; ; i++) {
>  		ret = hpsb_read(ci->host, ci->nodeid, ci->generation, addr,
>  				buffer, length);
> -		if (!ret)
> +		if (!ret || i == 3)
>  			break;
>  
>  		if (msleep_interruptible(334))

-- 



