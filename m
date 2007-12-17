Subject: Re: [PATCH] firewire: fw-ohci: Dynamically allocate buffers for
	DMA descriptors
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <59ad55d30712171257ja85d962lf95ba7619ca9cdb5@mail.gmail.com>
References: <1197665906.27951.26.camel@aries.csail.mit.edu>
	<476463F9.2050902@s5r6.in-berlin.de>
	<1197778578.27414.63.camel@pisces.mit.edu>
	<47652316.1090905@s5r6.in-berlin.de>
	<1197825693.27414.71.camel@pisces.mit.edu>
	<4765690D.50308@s5r6.in-berlin.de>
	<1197834949.27414.92.camel@pisces.mit.edu>
	<59ad55d30712171217k642f0ce3o99d20cf030d822ae@mail.gmail.com>
	<1197923385.27127.17.camel@aries.csail.mit.edu>
	<59ad55d30712171257ja85d962lf95ba7619ca9cdb5@mail.gmail.com>
Date: Mon, 17 Dec 2007 16:50:05 -0500
Message-Id: <1197928205.27127.38.camel@aries.csail.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Mon, 2007-12-17 at 15:57 -0500, Kristian Høgsberg wrote:
> With dualbuffer we can eliminate the gaps entirely.  You can receive a
> full mpeg2 frame without pading and all software needs to do is to
> point the decoder at the dma buffer.  With packet-per-buffer, you have
> to memcpy the payload chunks around to eliminate the gaps before you
> have a valid mpeg2 frame.  You're right that with OHCI 1.0 we can't
> achieve this, but a strong feature of the kernel ioctl api is that it
> provides this feature regardless of whether or not the hardware
> supports it.  So userspace can use it and it will work, and userspace
> doesn't have to worry about multiple types of dma programs.  And when
> we're running on OHCI1.0 hardware, we'll have to take a memcpy hit for
> those cases, that would have to happen somewhere in the stack anyway.
> Putting the fallback in the kernel makes the zero-copy api universally
> available so that when you have the hardware to support it, it will
> just work.
> 

Okay, I agree that it can all work assuming we allow this memcpy().  I
was under the impression that we were avoiding memcpy at all costs.  Now
that it's back on the table, I can understand doing it the way you
suggest.

That said, it won't _entirely_ eliminate the gaps because you will still
have a payload gap between each call to FW_CDEV_IOC_QUEUE_ISO since the
compaction will leave some padding left at the end of the buffer.

I'm still a bit hesitant about the whole dual-buffer thing.  It could
backfire for some users.  For example, if the application is just
grabbing an mpeg2 stream and then writing it to disk immediately, the
memcpy compaction will be wasted CPU, and may lead to dropped packets.
Whereas if we promised no compaction, that same application would run
faster.  Of course, in the case when the application was feeding the
stream directly to a decoder, the trade-off would be opposite.  So
there's no easy answer here.

> That's the theory anyway, of course, the fallback case is just
> starting to happen.  If we change libdc1394 to use only one
> fw_cdev_iso_packet per iso packet, and there should be no significant
> performance loss in doing so,

Yes, I will make that fix to libdc1394 regardless of where we go from
here.

-David




