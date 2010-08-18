Message-ID: <4C6B9F84.9010000@ladisch.de>
Date: Wed, 18 Aug 2010 10:53:24 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: lockdep false positive? -- firewire-core transaction timer vs.
	scsi-core host lock
References: <tkrat.1e48e021935dc8b7@s5r6.in-berlin.de>	<20100817143509.GC2838@zhy>
	<4C6AB76C.9060809@s5r6.in-berlin.de> <4C6B8562.1070902@ladisch.de>
	<4C6B9547.8060509@s5r6.in-berlin.de>
In-Reply-To: <4C6B9547.8060509@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Peter Zijlstra <peterz@infradead.org>, linux-kernel@vger.kernel.org, Yong Zhang <yong.zhang0@gmail.com>, Johannes Berg <johannes@sipsolutions.net>, linux1394-devel@lists.sourceforge.net, Thomas Gleixner <tglx@linutronix.de>

Stefan Richter wrote:
> Clemens Ladisch wrote:
> > Because we might be in interrupt context, replace del_timer_sync() with
> > del_timer().
> 
> Again, is the term "interrupt contexts" meant to include softIRQ contexts?

Yes:
http://www.kernel.org/pub/linux/kernel/people/rusty/kernel-locking/g618.html#GLOSS-INTERRUPTCONTEXT



