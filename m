Date: Mon, 12 May 2014 14:38:18 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: fix NULL derefencing in fwnet_probe()
Message-ID: <20140512143818.2ae752e6@kant>
In-Reply-To: <20140429094947.GA11409@devel>
References: <20140429094947.GA11409@devel>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daeseok Youn <daeseok.youn@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Apr 29 Daeseok Youn wrote:
> "dev" and "net" are NULL when alloc_netdev() is failed.
> So just unlock and return an error.
> 
> Signed-off-by: Daeseok Youn <daeseok.youn@gmail.com>

Pushed to linux1394.git.  Thank you.

> ---
>  drivers/firewire/net.c |    4 ++--
>  1 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/firewire/net.c b/drivers/firewire/net.c
> index 4af0a7b..c398645 100644
> --- a/drivers/firewire/net.c
> +++ b/drivers/firewire/net.c
> @@ -1462,8 +1462,8 @@ static int fwnet_probe(struct fw_unit *unit,
>  
>  	net = alloc_netdev(sizeof(*dev), "firewire%d", fwnet_init_dev);
>  	if (net == NULL) {
> -		ret = -ENOMEM;
> -		goto out;
> +		mutex_unlock(&fwnet_device_mutex);
> +		return -ENOMEM;
>  	}
>  
>  	allocated_netdev = true;

-- 
Stefan Richter
-=====-====- -=-= -==--
http://arcgraph.de/sr/



