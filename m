From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: RE: iso xmission and timing questions
Message-ID: <006201c2b818$20050140$2b416b82@ai.sri.com>
MIME-Version: 1.0
In-Reply-To: <3E1DCD00.8010305@keyww.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  9 11:57:06 2003
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

Video devices that transmit uncompressed data, using the IIDC spec, don't
transmit an ISO packet every ISO cycle.  But, they do transmit the same size
ISO packet every time they transmit; and the size is determined by the image
format.  For Linux reception, the same-size packet restriction doesn't seem
to matter on reception, it's perfectly happy with odd-size packets (I
checked this); but MSW drivers don't like the odd-size packets, and don't
work very well.  From looking at the Linux code in video1394, it probably
has to do with how the DMA requests are strung together at the OHCI
controller.

Cheers --Kurt

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Travis
> Griggs
> Sent: Thursday, January 09, 2003 11:27 AM
> Cc: Linux1394
> Subject: Re: iso xmission and timing questions
>
>
> Dan Maas wrote:
> > * Travis Griggs (tgriggs@keyww.com) wrote:
> >  > Hmmm, wonder what happens when you go to buf_packets = 2 :)
> >
> > Haven't tried that lately... Theoretically it WILL give you a 2-packet
> > buffer, and you'll get an interrupt for every single packet
> > sent. You'll have a tough time avoiding underflows of course :)
> >
> >  > I do know its doable. We do it in QNX :). It's convoluted in that
> >  > you assemble this big old packet structure. And then you dispatch it
> >  > to the device. But it wraps up nicely as a sendOneIsoPacket(uint8_t
> >  > *data, uint32_t count) api. And it sends pretty much _now_.
> >
> > Yes, we could offer that kind of interface too. Just find me enough
> > examples of applications that work better that way :). (file transfer
> > is one, 1394-based cameras might be another...)
> >
> > How does QNX let you know what cycle each packet is going to be
> > transmitted on? How does it let you know if you've under-flowed the
> > buffer? And does it transmit the data directly from your supplied
> > buffer, or is there another copy involved?
>
> OK... I'll see if I can reconstruct this, some of it from memory. We had
> experience with two different APIs in that "other OS". The first was a
> "high level interface" which involved the use of that OS's ideomatic
> practice of creating separate processes for "drivers" and then using
> high speed IPC to move data between them. With the first interface, we
> would initialize the device (get a handle, that kind of thing). Then to
> send a packet, one simply built up a structure which was the equivalent
> the linux1394 callback (data, len, sy, tag, speed, channel), and then
> one just executed a call with the handle and the address of the packet
> and a callback. The interesting thing was, we don't do anything in the
> callback, just return OK. Testing with this showed pretty good
> latencies. We said "send this", and it went accross fast and reliable.
> We were sending packets every 500 usecs (every 4 isoc cycles then). I
> wrote reading code on the other side that timed them and they were dead
> on. So the reader was pretty responsive too I guess.
>
> The problem with this high level interface was that it used lots of CPU
> cycles. And we didn't want to give those up. So we eventually switched
> to using a more "low level interface" which meant we linked a static
> library of functions. The examples for using this library were
> continuous duty cycles which actually played the tag match game to send
> every cycle, but send some cycles as ignored. When we did our
> sendOnePacket interface, it looks like we basically create a bunch of
> context configuration structures, tell the api to create the chain from
> them, and after that we just dispatch to it. To be completely fair, this
> implementation has never been tested on the recieving side. It is known
> that the code appears to work without dying or anything, but whether or
> not we actually are getting data out on the bus, we never got to that
> test yet.
>
> I don't see anything in there specifically about what cycle each packet
> is going to be transmitted on or underflow. Don't know about the copy. I
> think since that other OS does not have a kernel/user split (but rather
> strict isolation of all procs), it may not copy at all with this low
> level interface. I'm betting it just passes the pointer of the data to
> the DMA and says "here ya go!". I do see that the cycle matching flag is
> turned off. I see both of those concerns as concerns of an application
> using isoc read/write, but not intrinsic properties of isoc read/write
> itself. I could be very wrong about this though. To me, I think the
> concern about "underflow" is what causes my differences/confusion with
> the linux api. Basically, by doing bursty comm over the isoc bus, I plan
> on "underflowing" lots, intentionally. One could say that our in house
> device "underflows" lots. But I don't see this is a "bad thing". It's
> just intermitent use of the DMA transport.
>
> --
> Travis Griggs
> Key Technology
> One Man's Pink Plane is Another Man's Blue Plane
>
>
>
> -------------------------------------------------------
> This SF.NET email is sponsored by:
> SourceForge Enterprise Edition + IBM + LinuxWorld = Something 2 See!
> http://www.vasoftware.com
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




