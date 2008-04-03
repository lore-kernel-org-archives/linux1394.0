Message-ID: <47F55074.6060103@s5r6.in-berlin.de>
Date: Thu, 03 Apr 2008 23:47:32 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: log regAccessFail events
References: <200804031718.24058.jwilson@redhat.com>
In-Reply-To: <200804031718.24058.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> logging them would be good, so we can see if they
> are a real problem we should be taking into account anywhere in the code.

Committed to linux1394-2.2.git with the following change:

> @@ -1351,6 +1353,9 @@ static irqreturn_t irq_handler(int irq, void *data)
>  		iso_event &= ~(1 << i);
>  	}
>  
> +	if (unlikely(event & OHCI1394_regAccessFail))
> +		fw_error("Register access failure\n");

+		fw_error("Register access failure - "
+			 "please notify linux1394-devel@lists.sf.net\n");
-- 
Stefan Richter
-=====-==--- -=-- ---==
http://arcgraph.de/sr/



