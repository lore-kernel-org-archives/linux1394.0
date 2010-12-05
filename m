Date: Sun, 5 Dec 2010 13:59:17 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 2/6] firewire: ohci: flush posted writes in the
	interrupt handler
Message-ID: <20101205135917.33675e8e@stein>
In-Reply-To: <4CF4A6A3.7090009@ladisch.de>
References: <4CF4A639.2020405@ladisch.de>
	<4CF4A6A3.7090009@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Nov 30 Clemens Ladisch wrote:
> Make sure that interrupt event clear bit writes are executed before the
> interrupt handler returns.
> 
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> ---
>  drivers/firewire/ohci.c |    3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -1838,7 +1838,8 @@ static irqreturn_t irq_handler(int irq,
>  		spin_lock(&ohci->lock);
>  		update_bus_time(ohci);
>  		spin_unlock(&ohci->lock);
> -	}
> +	} else
> +		flush_writes(ohci);
>  
>  	return IRQ_HANDLED;
>  }

I suggest I commit this with the title "...flush MMIO writes in the
interrupt handler".
-- 
Stefan Richter
-=====-==-=- ==-- --=-=
http://arcgraph.de/sr/



