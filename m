Message-ID: <4CD7B0FB.8090901@s5r6.in-berlin.de>
Date: Mon, 08 Nov 2010 09:12:43 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: net: rate-limit log spam at transmit failure
References: <tkrat.01ca17fba0508ae0@s5r6.in-berlin.de>	
	<tkrat.1b9925fa1d199c23@s5r6.in-berlin.de>	
	<tkrat.18b9f67ac78dcbea@s5r6.in-berlin.de>	
	<tkrat.276aeae22ec60090@s5r6.in-berlin.de>	
	<1289100404.3277.28.camel@maxim-laptop>	
	<1289100737.3277.32.camel@maxim-laptop>	
	<4CD6957C.5030504@s5r6.in-berlin.de>
	<1289180517.4318.3.camel@maxim-laptop>
In-Reply-To: <1289180517.4318.3.camel@maxim-laptop>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Maxim Levitsky <maximlevitsky@gmail.com>
Cc: netdev@vger.kernel.org, linux1394-devel@lists.sourceforge.net

Maxim Levitsky wrote:
> But why the timeout is  never set?

It is set to the default 0.1s per IEEE 1394 in core-card.c::fw_card_initialize.

If card->split_timeout_jiffies or card->split_timeout_cycles /ever/ become
zero, then only due to a memory corrupting bug.

> Also, note that I see here that if I send a TCP stream from one system
> to another then the system that recieves the packets (and sends TCP
> acks), still overflows the queue (error 10, and confirmed by printks).

OK, I'll send a stricter version of "firewire: net: throttle TX queue before
running out of tlabels".
-- 
Stefan Richter
-=====-==-=- =-== -=---
http://arcgraph.de/sr/



