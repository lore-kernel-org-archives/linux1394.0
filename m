From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: How to synchronize two (or more) data streams
Message-ID: <20030409162218.A3895@morpheus>
References: <3E93B33B.3000309@keyww.com> <20030409032156.A2889@morpheus> <3E947B3A.8020400@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3E947B3A.8020400@ict.tuwien.ac.at>; from weihs@ict.tuwien.ac.at on Wed, Apr 09, 2003 at 09:57:46PM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  9 13:23:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Travis Griggs <tgriggs@keyww.com>, Linux1394 <linux1394-devel@lists.sourceforge.net>

Thanks Manfred, I never knew it was that easy :)

> > as long as the total size of your buffer is less than 1 second
> > (8000 packets), the high-order bits of the cycle count register,
> > including the seconds bits, should still be 100% accurate.

I should mention that this assumes you are receiving a packet on every
cycle. If packets are coming in less often, the maximum buffer size is
smaller. e.g. If you are only receiving a packet every other cycle,
then the maximum buffer size is 4000 packets. (basically you just need
to make sure that no two packets in the buffer will ever be received
more than a second apart).

One final note: be aware that if irq_interval is not 1, or if you are
in multi-channel reception mode (even with irq_interval = 1), then you
are using OHCI's "buffer-fill" mode. This means the handler is
triggered when a fixed number of *bytes* of data come in. The exact
number will depend on your values for irq_interval and
max_packet_size, but typically it is a few hundred bytes. If the
trigger threshold is 100 bytes, and you receive 99 bytes of data, the
handler will not run until the next byte comes in (no matter how long
that takes). So, if packets are coming in at a very slow trickle, you
need to watch out for this extra source of latency. One solution is to
set irq_interval=1, which selects "packet-per-buffer" mode, where the
handler is triggered for every packet regardless of its size. (however
this mode is less efficient for high-bandwidth streams like DV, and
the OHCI chipset does not allow packet-per-buffer to be used in
conjunction with multi-channel reception).

Regards,
Dan




