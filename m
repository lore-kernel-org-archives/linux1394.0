From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso update & documentation
Message-ID: <20021026144542.A16521@morpheus>
References: <20021025233437.A15431@morpheus> <3DBADF52.2040609@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3DBADF52.2040609@ict.tuwien.ac.at>; from weihs@ict.tuwien.ac.at on Sat, Oct 26, 2002 at 08:30:42PM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 26 11:46:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: linux1394-devel@lists.sourceforge.net

* Manfred Weihs (weihs@ict.tuwien.ac.at) wrote:
> Fine. I just had a look at your documentation. What I found interesting, 
> is,  that everything (except the cycle parameter in the handlers) could 
> be implemented using the existing libraw1394 api.

If you can find a way to use the existing API let me know... Keep in
mind the underlying implementation of rawiso is *very* different. It
might be possible if some of the handler parameters were offered as
separate API calls (raw1394_iso_get_current_cycle() etc...). But, I'd
rather make a clean break than complicate the API more than
necessary. (in the case of get_current_cycle(), the return value would
ONLY be correct inside a packet handler, so I prefer to pass it as a
parameter)

One issue that has come up is re-entrancy of libraw1394 from the user
packet handler. For example, it may make sense to allow calling
raw1394_iso_stop() and raw1394_iso_start() inside the packet handler,
e.g. in case of a buffer overflow. This would complicate the
libraw1394 code quite a bit. I would prefer to disallow calls to
raw1394 inside of a packet handler; the handler could request
stop/start or signal an error through its return value. What do you
think? Is it worth the trouble to make libraw1394 re-entrant?

Also, I have had to change the kernel raw1394 poll() method a bit. The
isochronous operation is a separate stream of events from the standard
read() interface. So, I have changed poll() to return POLLIN only for
standard read events and POLLOUT only for isochronous updates. As long
as applications check for both POLLIN and POLLOUT, we should be fine
and fully backwards-compatible, but this will need some testing.

> I only have one comment: In the function raw1394_iso_recv_init we do not 
> need the speed argument. We only need the speed for transmission to 
> control the speed we use for transmission; but on the receiving side we 
> cannot control the speed, we just can take and handle the packets...

OK got that, I will delete the speed argument.

Dan



