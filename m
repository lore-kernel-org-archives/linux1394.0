From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: How to synchronize two (or more) data streams
Message-ID: <20030409032156.A2889@morpheus>
References: <3E93B33B.3000309@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3E93B33B.3000309@keyww.com>; from tgriggs@keyww.com on Tue, Apr 08, 2003 at 10:44:27PM -0700
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  9 00:23:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

Assuming all the input streams are on the same bus, you could use the
cycle count register. The cycle number, as passed to your handler by
rawiso, does wrap every second, but you should be able to get an
accurate number for the seconds field by querying the full cycle count
register from within your packet handler. 

(hmm, I thought there was a libraw1394 API for this - turns out there
isn't, but it would be easy to add since it's already implemented in
the kernel. Just add a new ioctl to raw1394 that calls the hosts's
devctl() handler with GET_CYCLE_COUNTER and return the result).

The low-order bits of the cycle count register won't accurately
reflect the packet reception time, because packets sit in the
reception buffer for an unknown length of time before your handler is
called. (the cycle number that rawiso passes to your handler is
determined in a different way and is guaranteed to be correct). But as
long as the total size of your buffer is less than 1 second (8000
packets), the high-order bits of the cycle count register, including
the seconds bits, should still be 100% accurate. So, take the cycle
number that rawiso passes to your handler, and put it together with
the seconds bits from the cycle counter register, and you'll end up
with the exact seconds and cycles the packet was received.

Do you have any control over the transmitters? If so, you could also
have the transmitters put a timestamp in each of the packets they
transmit, and use that for synchronization. You could even use both
techniques and check them against each other for redundancy.

Regards,
Dan



