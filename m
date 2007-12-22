Message-ID: <476D2040.1050607@s5r6.in-berlin.de>
Date: Sat, 22 Dec 2007 15:33:36 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: CycleTooLong interrupt management
References: <tkrat.6092d1692a9edba9@s5r6.in-berlin.de>
In-Reply-To: <tkrat.6092d1692a9edba9@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote on 2007-12-09:
> @@ -1078,6 +1078,12 @@ static irqreturn_t irq_handler(int irq, 
>  	if (unlikely(event & OHCI1394_postedWriteErr))
>  		fw_error("PCI posted write error\n");
>  
> +	if (unlikely(event & OHCI1394_cycleTooLong)) {
> +		fw_notify("isochronous cycle too long\n");
> +		reg_write(ohci, OHCI1394_LinkControlSet,
> +			  OHCI1394_LinkControl_cycleMaster);
> +	}

I need to rate-limit this.  The Fire-i IIDC camera for example will
gladly send too large packets all the time if told to do so.  This will
fill up the syslog with "cycle too long" messages quickly.
-- 
Stefan Richter
-=====-=-=== ==-- =-==-
http://arcgraph.de/sr/



