Message-ID: <3E943E5A.9020603@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: How to synchronize two (or more) data streams
References: <3E93B33B.3000309@keyww.com> <20030409032156.A2889@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  9 08:39:03 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

Dan Maas wrote:
> Assuming all the input streams are on the same bus, you could use the
> cycle count register. The cycle number, as passed to your handler by
> rawiso, does wrap every second, but you should be able to get an
> accurate number for the seconds field by querying the full cycle count
> register from within your packet handler.
> 
> (hmm, I thought there was a libraw1394 API for this - turns out there
> isn't, but it would be easy to add since it's already implemented in
> the kernel. Just add a new ioctl to raw1394 that calls the hosts's
> devctl() handler with GET_CYCLE_COUNTER and return the result).
> 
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
> 
> Do you have any control over the transmitters? If so, you could also
> have the transmitters put a timestamp in each of the packets they
> transmit, and use that for synchronization. You could even use both
> techniques and check them against each other for redundancy.

Thanks for the tips-n-hints Dan. I'm not sure I'm doing this right 
though. :(

I added the following to the raw1394.h file:

int raw1394_get_cycle_counter(raw1394handle_t handle);

and the implementation in the iso.c file:

int raw1394_get_cycle_counter(raw1394handle_t handle)
{
     return ioctl(handle->fd, 1, NULL);
}

This is based on I read the hosts.h file, around line 13:

/* Arg is void, return value is the hardware cycle counter value. */
GET_CYCLE_COUNTER,

I didn't have anywhere to refer to the enum in the iso.c file, so I just 
hardcoded the 1 for original testing. And if I understand correctly, the 
ioctl arg is ignored (thus my NULL) and the the cycle count is in the 
return value. Or do I misread the comment there and need to pass a 
pointer for the return value? Implemented as above, I'm seeing all -1's 
as the cycle counter in my little howdyget/howdysend test programs. Any 
ideas? Maybe I'll go try the pointer arg approach and see what that does.

I'm going on faith that this will work, but one thing I don't understand 
is how it will indeed work. Let's say I'm bursting along, getting bursts 
in the 1000 callback at a time range. What happens when that range 
straddles two cycles. IOW, if the range of packets starts at cycle 7500 
and ends at cycle 500 in the next cycle counter. Wont all of my 1000 
queries return the cycle counter that belongs to the latter cycle counter?

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




