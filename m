Message-ID: <3E947B3A.8020400@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: How to synchronize two (or more) data streams
References: <3E93B33B.3000309@keyww.com> <20030409032156.A2889@morpheus>
In-Reply-To: <20030409032156.A2889@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  9 12:59:01 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Travis Griggs <tgriggs@keyww.com>, Linux1394 <linux1394-devel@lists.sourceforge.net>

Dan Maas wrote:
> (hmm, I thought there was a libraw1394 API for this - turns out there
> isn't, but it would be easy to add since it's already implemented in
> the kernel. Just add a new ioctl to raw1394 that calls the hosts's
> devctl() handler with GET_CYCLE_COUNTER and return the result).

There is no need for this. You can just use an ordinary read request. I 
use this code fragment for a similar purpose:
if (raw1394_read(handle, 0xffc0 | raw1394_get_local_id(handle),
                  0xFFFFF0000200ull, 4, (quadlet_t*) buf) < 0) {
	fprintf(stderr,"cannot read cycle time\n");
}

If we add a special call to the raw1394 api, I would rather add a 
general call to read local registers (which cannot return a generation 
error), but definitely not one just to read the CYCLE_TIME register.

> The low-order bits of the cycle count register won't accurately
> reflect the packet reception time, because packets sit in the
> reception buffer for an unknown length of time before your handler is
> called. (the cycle number that rawiso passes to your handler is
> determined in a different way and is guaranteed to be correct). But as
> long as the total size of your buffer is less than 1 second (8000
> packets), the high-order bits of the cycle count register, including
> the seconds bits, should still be 100% accurate. So, take the cycle
> number that rawiso passes to your handler, and put it together with
> the seconds bits from the cycle counter register, and you'll end up
> with the exact seconds and cycles the packet was received.

It should be mentioned (although it might be obvious) that if the cycle 
number from rawiso is greater than the cycle count in the CYCLE_TIME 
register, then you should use then second count of the CYCLE_TIME 
register minus 1 (because then there was a wraparound in the CYCLE_TIME 
register after the packet reception).

Manfred




