Message-ID: <20050519144328.91962.qmail@web33013.mail.mud.yahoo.com>
From: Joseph Richey <runner_31337@yahoo.com>
Subject: Re: raw1394_start_async_stream help
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May 19 07:46:54 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Replying to myself...

> For raw1394_start_async_stream(), what value should
be
> passed in for the speed parameter. The closest
example
> I could find was this very old post about the
> deprecated raw1394_start_iso_write() which also
takes
> an unsigned int for a speed. 
> 
>
http://sourceforge.net/mailarchive/message.php?msg_id=658102
> 
> Are the values the same for both? 

Tracing the calls through user space and the kernel, I
can't even find where the code really uses speed. In
raw1394_start_async_stream() speed is only used at:
	req.address = ((__u64)channel << 48) | speed;

Entering kernel space the call trace is:
  raw1394_write()
    state_connected()
      handle_async_request()

In state_connected() node is set to the upper 48 bits
of req.address (which is actually the channel), so the
lower 16 bits are never used. In
handle_async_request() addr is set to the lower 48
bits of address, but it is never used in
RAW1394_REQ_ASYNC_STREAM case statement. So is this
just an unused parameter, or I am just missing
something?

> And either way,
> wouldn't it be better for
raw1394_start_async_stream()
> to take a raw1394_iso_speed enumeration or something
> rather than a generic unsigned int? Of course, if
the
> above post has the correct values for speed, then
that
> enum's values don't line up correctly, so some magic
> would have to occur in raw1394_start_async_stream()
> before it uses speed.
> 
> Joey Richey
> 

Also, a couple of other questions:
- Do I have to call raw1394_iso_xmit_init() or
something to allocate the channel number? Section
6.2.3A of IEEE1394a-2000 makes it sound like you have
to.
- For reception, do you just use the standard iso
reception api, listing on the same channel?


__________________________________________________
Do You Yahoo!?
Tired of spam?  Yahoo! Mail has the best spam protection around 
http://mail.yahoo.com 



