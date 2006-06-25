Message-ID: <449EC774.5060908@s5r6.in-berlin.de>
Date: Sun, 25 Jun 2006 19:27:16 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH 2.6.17-mm1 4/3] ieee1394: convert ieee1394_transactions
	from semaphores to waitqueue
References: <449BEBFB.60302@s5r6.in-berlin.de>
	<200606230904.k5N94Al3005245@shell0.pdx.osdl.net>
	<30866.1151072338@warthog.cambridge.redhat.com>
	<tkrat.df6845846c72176e@s5r6.in-berlin.de>
	<tkrat.9c73406a85ae9ce4@s5r6.in-berlin.de>
	<tkrat.e74b06c4105348f6@s5r6.in-berlin.de>
	<tkrat.2ff7b57397a5a37e@s5r6.in-berlin.de>
	<tkrat.3f9c07538e381afd@s5r6.in-berlin.de>
In-Reply-To: <tkrat.3f9c07538e381afd@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

I wrote on 2006-06-24:
> +	return wait_event_interruptible(tlabel_wq,
> +					!hpsb_get_tlabel_atomic(packet));

Hmm. "Linux Device Drivers" says about wait_event_interruptible(wq, 
condition): ''Note that @condition may be evaluated an arbitrary number 
of times, so it should not have any side effects.''

Alas the hpsb_get_tlabel_atomic() _does_ have a side effect, but only 
when !hpsb_get_tlabel_atomic(packet) is true.

The current implementation of wait_event_interruptible() seems to 
evaluate @condition multiple times if it is false but only _once_ while 
it is true. May I rely on this fact or do I have to rewrite the 
condition to be completely free of side effects?

I don't believe there would be ever a sensible implementation of 
wait_event_interruptible() which would evaluate @condition again after 
it became true.

Thanks,
-- 
Stefan Richter
-=====-=-==- -==- ==--=
http://arcgraph.de/sr/



