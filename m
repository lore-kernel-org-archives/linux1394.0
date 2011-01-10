Date: Mon, 10 Jan 2011 23:37:57 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 2/3] firewire: cdev: always wait for outbound
	transactions to complete
Message-ID: <20110110233757.5b734c93@stein>
In-Reply-To: <20110110232332.1d8bbbba@stein>
References: <4D2B333E.5040500@ladisch.de> <4D2B33B7.6030902@ladisch.de>
	<20110110232332.1d8bbbba@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Jan 10 Stefan Richter wrote:
> On Jan 10 Clemens Ladisch wrote:
> > We must not use fw_cancel_transaction() because it cannot correctly
> > abort still-active transactions.  The only place in core-cdev where this
> > matters is when the file is released.  Instead of trying to abort the
> > transactions, we wait for them to complete normally, i.e., until all
> > outbound transaction resources have been removed from the IDR tree.
> [...]
> 
> Looks good to me, though I wonder about the waitqueue usage.  There is now
> an additional wake_up() within each transaction completion (tasklet
> context).

Strike that.  It is merely an

> > +	if (client->in_shutdown)
> > +		wake_up(&client->tx_flush_wait);

i.e. not during normal operation.
-- 
Stefan Richter
-=====-==-== ---= -=-=-
http://arcgraph.de/sr/



