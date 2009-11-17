Message-ID: <4B030501.1050803@s5r6.in-berlin.de>
Date: Tue, 17 Nov 2009 21:18:09 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH firewire] Make cycleMatch ISO transmission work
References: <20091117172917.GA7866@redhat.com>
In-Reply-To: <20091117172917.GA7866@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> @@ -1439,6 +1441,20 @@ static irqreturn_t irq_handler(int irq, 
>  			  OHCI1394_LinkControl_cycleMaster);
>  	}
>  
> +	if (unlikely(event & OHCI1394_cycleInconsistent)) {
> +		/*
> +		 * We need to clear this event bit in order to make
> +		 * cycleMatch ISO transmission work.  In theory we should

Indeed.  Good catch.  BTW, iso reception with cycleMatch flag is
affected as well --- according to the spec.

I'll queue this fix for 2.6.33(-rc1).  Actually it is easy enough to go
in quicker, but apparently ffado is the only big user of the cycle match
feature, and we also need to merge at least the iso xmit hardware
timestamp extension to fw-ohci and fw-cdev to get ffado going.

> +		 * stop all running ISO transmission streams now, and restart
> +		 * them at least least two cycles later.  In practice we

One 'least' too many. :-)

> +		 * don't have a way to tell userspace what happened, so
> +		 * we quietly hope that a Bus Reset came along somewhere
> +		 * around now. . .  FIXME, but it won't be easy.
> +		 */
> +		if (printk_ratelimit())
> +			fw_notify("isochronous cycle inconsistent\n");
> +	}

The kernel could do something by itself behind userspace's back.  But
whether we need that is another question.  The spec says /should/ rather
than /shall/.  And ffado is already monitoring cycles and acts on cycle
discrepancies to some degree, AFAIU.

May I change the comment like this?

		/*
		 * We need to clear this event bit in order to make
		 * cycleMatch isochronous I/O work.  In theory we should
		 * stop active cycleMatch iso contexts now and restart
		 * them at least two cycles later.  (FIXME?)
		 */
-- 
Stefan Richter
-=====-==--= =-== =---=
http://arcgraph.de/sr/



