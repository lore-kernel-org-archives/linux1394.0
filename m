Message-ID: <3DBBEBA1.6000108@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: rawiso update & documentation
References: <20021025233437.A15431@morpheus> <3DBADF52.2040609@ict.tuwien.ac.at> <20021026144542.A16521@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 27 05:36:03 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

Dan Maas wrote:
> * Manfred Weihs (weihs@ict.tuwien.ac.at) wrote:
> 
>>Fine. I just had a look at your documentation. What I found interesting, 
>>is,  that everything (except the cycle parameter in the handlers) could 
>>be implemented using the existing libraw1394 api.
> 
> 
> If you can find a way to use the existing API let me know... Keep in
> mind the underlying implementation of rawiso is *very* different. It

And therefore I found it interesting, that on the higher layers they are 
that similar. Except the cycle number feature, you can implement a 
libraw1394 implementing your API while using the old drivers.
The iso reception mechanism is almost the same. Both (the new and the 
old) APIs have a function to start and to stop isochronous reception and 
a handler, that will be called by raw1394_loop_iterate. One minor 
difference is, that in the new API you can control the size of the 
kernel's buffer for iso packets, while in the old one that was fixed.
The iso transmission is a bit more different, but still you can make 
libraw1394 keep track of the number of queued (i.e. unsent) isochronous 
packets in the kernels buffer and let raw1394_loop_iterate call the 
transmission handler, if necessary.

> might be possible if some of the handler parameters were offered as
> separate API calls (raw1394_iso_get_current_cycle() etc...). But, I'd
> rather make a clean break than complicate the API more than
> necessary. (in the case of get_current_cycle(), the return value would
> ONLY be correct inside a packet handler, so I prefer to pass it as a
> parameter)

As I wrote, the cycle count is the only feature, that could not easily 
be implemented (because the lowlevel drivers do [did] not report it). 
You can read the local cycle count register, but since the packets are 
reported delayed to the higher layers, that will not help...

> One issue that has come up is re-entrancy of libraw1394 from the user
> packet handler. For example, it may make sense to allow calling
> raw1394_iso_stop() and raw1394_iso_start() inside the packet handler,
> e.g. in case of a buffer overflow. This would complicate the
> libraw1394 code quite a bit. I would prefer to disallow calls to
> raw1394 inside of a packet handler; the handler could request
> stop/start or signal an error through its return value. What do you
> think? Is it worth the trouble to make libraw1394 re-entrant?

I do not see the real reason, why it makes the trouble. The only problem 
I see, is that the handler will call itself, because raw1394_iso_stop 
will internally call raw1394_loop_iterate to get the result of stopping. 
I think, it probably would be better, that the write function used to 
write the stop request to the device file would immediatly return the 
result rather then queuing a request that must be read (using 
raw1394_loop_iterate); for example my config ROM functions do that. I 
think, many raw1394 functions could immediately return the result; just 
asynchronous transactions must queue the result, because it is not 
available immediatley after the request.
But maybe it would be cleaner for these functions (that immediately 
return the result) to switch from write over to ioctl...

> Also, I have had to change the kernel raw1394 poll() method a bit. The
> isochronous operation is a separate stream of events from the standard
> read() interface. So, I have changed poll() to return POLLIN only for
> standard read events and POLLOUT only for isochronous updates. As long
> as applications check for both POLLIN and POLLOUT, we should be fine
> and fully backwards-compatible, but this will need some testing.

That is no good idea. If I get POLLOUT, that indicates, that I should be 
able to write to the device file without blocking, and POLLIN indicates 
that I can read without blocking. If you change that behaviour, that 
will be very misleading.

Manfred




