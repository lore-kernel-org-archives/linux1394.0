Message-ID: <4C6B9547.8060509@s5r6.in-berlin.de>
Date: Wed, 18 Aug 2010 10:09:43 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: lockdep false positive? -- firewire-core transaction timer vs.
	scsi-core host lock
References: <tkrat.1e48e021935dc8b7@s5r6.in-berlin.de>	<20100817143509.GC2838@zhy>
	<4C6AB76C.9060809@s5r6.in-berlin.de> <4C6B8562.1070902@ladisch.de>
In-Reply-To: <4C6B8562.1070902@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Peter Zijlstra <peterz@infradead.org>, linux-kernel@vger.kernel.org, Yong Zhang <yong.zhang0@gmail.com>, Johannes Berg <johannes@sipsolutions.net>, linux1394-devel@lists.sourceforge.net, Thomas Gleixner <tglx@linutronix.de>

Clemens Ladisch wrote:
> firewire: core: do not use del_timer_sync() in interrupt context
> 
> Because we might be in interrupt context, replace del_timer_sync() with
> del_timer().

Again, is the term "interrupt contexts" meant to include softIRQ contexts?

(Nothing in firewire-core/-sbp2/-net etc. is called in hardware
interrupts.  BTW, we actually could and maybe should change all the
spinlocks in them from spin_lock_irq to spin_lock_bh.  Only
firewire-ohci's local ohci->lock needs to be IRQ safe.  OTOH this could
change if somebody comes up with a migration of the stack to threaded
IRQ handling.)
-- 
Stefan Richter
-=====-==-=- =--- =--=-
http://arcgraph.de/sr/



