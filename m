Message-ID: <449EE9F9.1020703@s5r6.in-berlin.de>
Date: Sun, 25 Jun 2006 21:54:33 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH 2.6.17-mm1 5/3] ieee1394: raw1394: remove redundant
	counting semaphore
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
	<tkrat.fc5e105c2b4b5ef5@s5r6.in-berlin.de>
In-Reply-To: <tkrat.fc5e105c2b4b5ef5@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

I wrote:
...
> @@ -2864,25 +2877,23 @@ static int raw1394_release(struct inode 
...
> +		/* Sleep until more requests can be freed.
> +		 * FIXME?  This sleeps uninterruptibly. */
> +		wait_event(fi->wait_complete, (req = next_complete_req(fi)));
> +		free_pending_request(req);

We certainly cannot allow anybody to close the file with pending or 
orphaned complete requests, so maybe I should white-out that FIXME.
-- 
Stefan Richter
-=====-=-==- -==- ==--=
http://arcgraph.de/sr/



