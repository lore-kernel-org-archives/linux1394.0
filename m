Message-ID: <4C6BDA7E.4080203@ladisch.de>
Date: Wed, 18 Aug 2010 15:05:02 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: lockdep false positive? -- firewire-core transaction timer vs.
	scsi-core host lock
References: <tkrat.1e48e021935dc8b7@s5r6.in-berlin.de>
	<20100817143509.GC2838@zhy> <4C6AB76C.9060809@s5r6.in-berlin.de>
	<4C6B8562.1070902@ladisch.de> <1282121942.1926.3552.camel@laptop>
	<4C6BA757.7050108@ladisch.de>
	<tkrat.2aa42a952e4df4b1@s5r6.in-berlin.de>
In-Reply-To: <tkrat.2aa42a952e4df4b1@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Peter Zijlstra <peterz@infradead.org>, linux-kernel@vger.kernel.org, Yong Zhang <yong.zhang0@gmail.com>, Johannes Berg <johannes@sipsolutions.net>, linux1394-devel@lists.sourceforge.net, Thomas Gleixner <tglx@linutronix.de>

Stefan Richter wrote:
> Clemens Ladisch wrote:
> >  	spin_lock_irqsave(&card->lock, flags);
> >  	list_for_each_entry(t, &card->transaction_list, link) {
> >  		if (t == transaction) {
> > +			if (!del_timer(&t->split_timeout_timer))
> > +				goto timed_out;
> 
> +			if (!del_timer(&t->split_timeout_timer)) {
> +				spin_unlock_irqrestore(&card->lock, flags);
> +				goto timed_out;
> +			}

> Shall I commit with the added spin_unlocks?

I can obviously not be trusted to do this correctly; please go ahead.


Regards,
Clemens



