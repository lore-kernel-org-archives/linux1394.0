Message-ID: <20090905163252.4085.qmail@stuge.se>
Date: Sat, 5 Sep 2009 18:32:52 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: libraw1394 and kernel API/ABI
References: <1249656488.3886.36.camel@localhost.localdomain>
	<4A7C7749.9080209@s5r6.in-berlin.de>
	<27dd34e60908101608n46156f3eg62b4b5e360a2e79@mail.gmail.com>
	<4A9E7629.60007@s5r6.in-berlin.de>
	<1251902998.3383.15.camel@localhost.localdomain>
	<4A9FF6D6.6000706@s5r6.in-berlin.de>
	<20090905125304.29552.qmail@stuge.se>
	<tkrat.02a6faaa74790deb@s5r6.in-berlin.de>
	<20090905135518.8676.qmail@stuge.se>
	<4AA27972.5010905@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <4AA27972.5010905@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> I think I wanted to say that the raw1394 kernel ABI was (probably) 
> designed with the intention to hide it behind the library, while
> the firewire-cdev ABI was not geared towards any specific library
> from the outset.

That's good - I know little about firewire-cdev and even less about
raw1394. I've only done some testing with libraw1394 but I certainly
don't have a strong preference to keep using it if there's a kernel
interface which is as easy, easier, or more powerful yet still not
much more difficult to use.


> The difficulties with the isochronous part of the firewire-cdev ABI
> were to a large degree caused by mine and Kristian's unawareness of
> the fact that dual buffer IR DMA is not available on about half of
> all hardware, and buggy on some of the hardware which offers it.

I think this is a very valuable experience. It would further help me
personally to have a means of determining this capability at run
time.


> > My use of 1394 is for video transport.
> 
> I'd personally encourage new development to be based on
> firewire-cdev rather than libraw1394, because of the mentioned
> deficiencies of libraw1394 v1...v2's API.

Cool! I'll look into that, then. I still go in the aspiring developer
category I think..


> boring boiler plate code,

So is there currently an example of how to use firewire-cdev?
(Ouch, that name is so long..)


> So, are you using IT or IR or both?

I want to use IR first and foremost. IT is interesting too, but not
immediately important.


> If IR, are you dealing with a stream format with variable packet
> size?

How to find out? I ideally want to handle any arbitrary DV camera
that is attached, be id SD or HD, PAL or NTSC. :)


> If yes, how would you like to have a choice between dual-buffer
> (where it works) and a necessarily CPU intensive fallback (where
> dual-buffer doesn't work) be presented to userspace?  (Should the
> fallback be implemented in userspace or in kernelspace?)

In my case I'm creating an appliance, so I could pick hardware with
the best performance for my task. Everyone loves easy interfaces, and
having the fallback live in kernelspace is convenient. It might also
make more sense from a performance perspective, because the kernel
has much higher timer resolution?


> Would application programmers want a choice to use
> packet-per-buffer even on hardware on which dual-buffer is
> available?

I want video data quickly, so maybe I would opt for
packet-per-buffer even if it would waste some memory?


> (Input from other active or former or aspiring application
> developers to this subject would be very appreciated as well of
> course.)

I'm not sure where they are, if there are any. I have looked around a
bit to find others doing things similar to mine, but found nothing
which still seems active..


//Peter



