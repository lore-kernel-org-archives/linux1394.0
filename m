From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: How to synchronize two (or more) data streams
Message-ID: <20030409211715.A4368@morpheus>
References: <3E93B33B.3000309@keyww.com> <20030409032156.A2889@morpheus> <3E943E5A.9020603@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3E943E5A.9020603@keyww.com>; from tgriggs@keyww.com on Wed, Apr 09, 2003 at 08:38:02AM -0700
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  9 18:18:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

Hi Travis - as Manfred explained, you don't need to implement a new
ioctl, you can just use a standard read request.

> I'm going on faith that this will work, but one thing I don't
> understand is how it will indeed work. Let's say I'm bursting along,
> getting bursts in the 1000 callback at a time range. What happens
> when that range straddles two cycles. IOW, if the range of packets
> starts at cycle 7500 and ends at cycle 500 in the next cycle
> counter. Wont all of my 1000 queries return the cycle counter that
> belongs to the latter cycle counter?

As described in my last mail, the critical condition is that no two
packets in the receive buffer can be more than a second apart... If
you are using buffer-fill mode, there will be a problem if one of the
transmitters shuts off for a long time, because its packets may sit in
the receive buffer indefinitely. So, I suggest you request
packet-per-buffer mode by setting irq_interval=1.

(Are you using multi-channel reception for this? Unfortunately,
packet-per-buffer mode is not available if you're doing multi-channel
reception. If that is the case though, there might be other good ways
to synchronize the streams, since all the packets from a particular
cycle will always arrive together)

Regards,
Dan




