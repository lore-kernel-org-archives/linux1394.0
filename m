From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: iso xmission and timing questions
Message-ID: <20030108165605.B21495@morpheus>
References: <3E1B612C.5070203@keyww.com> <20030107194753.A19838@morpheus> <3E1B7E93.1070006@keyww.com> <20030107210905.A20028@morpheus> <3E1C6993.80105@keyww.com> <20030108141145.A21202@morpheus> <3E1C92A6.90401@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3E1C92A6.90401@keyww.com>; from tgriggs@keyww.com on Wed, Jan 08, 2003 at 01:05:42PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  8 13:57:12 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

* Travis Griggs (tgriggs@keyww.com) wrote:
> Hmmm, wonder what happens when you go to buf_packets = 2 :)

Haven't tried that lately... Theoretically it WILL give you a 2-packet
buffer, and you'll get an interrupt for every single packet
sent. You'll have a tough time avoiding underflows of course :)

> I do know its doable. We do it in QNX :). It's convoluted in that
> you assemble this big old packet structure. And then you dispatch it
> to the device. But it wraps up nicely as a sendOneIsoPacket(uint8_t
> *data, uint32_t count) api. And it sends pretty much _now_.

Yes, we could offer that kind of interface too. Just find me enough
examples of applications that work better that way :). (file transfer
is one, 1394-based cameras might be another...)

How does QNX let you know what cycle each packet is going to be
transmitted on? How does it let you know if you've under-flowed the
buffer? And does it transmit the data directly from your supplied
buffer, or is there another copy involved?

> So how many copies total from the app programmers point of view? As
> it is now, I have to write my data into the data* of the callback,
> so there's one copy in the current. Would it be just the one, or
> would there actually be two copies?

With the current rawiso API, it's one copy - your app writes to the
DMA buffer, and the card reads it directly from there.

The simplest version of a blocking-write API would have two copies -
your app writes to its own data buffer, which iso_write() would then
copy into the DMA buffer. (this is how the old Linux ISO system
worked)

With a more complex implementation I could have the kernel lock down
your supplied buffer and then DMA it directly to the 1394 card. (this
is not the type of thing I can just do in a day though, I have to
learn more about the Linux direct-DMA methods)... Or, the API could
supply you with a pointer into the DMA buffer that you'd have to write
the packet to.

> > The receiver definitely sees zero-length packets. A "zero-length"
> > packet still has an isochronous packet header, and is received just
> > like a data-bearing packet.
>
> Yuck. You'd think there'd be a way to filter this stuff out for 
> performance reasons. Why waste time processing dataless callbacks?

Well the handler can just say "if(size == 0) return RAW1394_ISO_OK;"...
Most of the work is done by the kernel, which has to parse each packet
*before* it can find out how much data it carries...

Regards,
Dan



