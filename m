Message-ID: <449DA6F4.9070105@s5r6.in-berlin.de>
Date: Sat, 24 Jun 2006 22:56:20 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH 2.6.17-mm1 4/3] ieee1394: convert	ieee1394_transactions
	from semaphores to waitqueue
References: <449BEBFB.60302@s5r6.in-berlin.de>	
	<200606230904.k5N94Al3005245@shell0.pdx.osdl.net>	
	<30866.1151072338@warthog.cambridge.redhat.com>	
	<tkrat.df6845846c72176e@s5r6.in-berlin.de>	
	<tkrat.9c73406a85ae9ce4@s5r6.in-berlin.de>	
	<tkrat.e74b06c4105348f6@s5r6.in-berlin.de>	
	<tkrat.2ff7b57397a5a37e@s5r6.in-berlin.de>	
	<tkrat.3f9c07538e381afd@s5r6.in-berlin.de>	
	<449D7A53.4080605@s5r6.in-berlin.de>
	<1151172766.3181.75.camel@laptopd505.fenrus.org>
	<449DA08A.10209@s5r6.in-berlin.de>
In-Reply-To: <449DA08A.10209@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arjan van de Ven <arjan@infradead.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

I wrote:
> It looks like fi->complete_sem is a actually a counting semaphore. It 
> could perhaps be replaced by a wait queue plus an atomic counter.

...which would be a semaphore. %-|
-- 
Stefan Richter
-=====-=-==- -==- ==---
http://arcgraph.de/sr/



