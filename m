Subject: Re: rawiso 2.4 backport / ioctl stuff
From: Bob Ham <rah@bash.sh>
In-Reply-To: <20030311120226.A5821@morpheus>
References: <20030302181625.B2019@morpheus>
	 <1046651483.10533.16.camel@insanity.tek.net>
	 <20030302202712.A2204@morpheus>
	 <1046692568.10526.58.camel@insanity.tek.net>
	 <20030303081230.A3238@morpheus> <1046802721.8603.81.camel@insanity.tek.net>
	 <20030304141059.A6407@morpheus>
	 <1046816608.8609.157.camel@insanity.tek.net>
	 <20030305001830.A7323@morpheus>
	 <1047399839.10181.204.camel@insanity.tek.net>
	 <20030311120226.A5821@morpheus>
Message-Id: <1047407989.10170.273.camel@insanity.tek.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 11 10:41:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

On Tue, 2003-03-11 at 17:02, Dan Maas wrote:

> I think you are saying that Jack wants to run
> all of the input and output buffers in perfect synch, i.e. on every
> call into Jack, it expects to receive precisely N samples and transmit
> precisely N samples.

Yep, this is how jack operates.

> It is going to be difficult to achieve those
> tolerances with AMDTP. 

Indeed.  Expecially seeing as it also constrains N to 2^M.

> If Jack requires N to be the same all of the time, then you will have
> to introduce an internal buffer between AMDTP and Jack, to smooth over
> the fluctuations in block size. (e.g. if Jack wants exactly 1024
> samples every time, you'll need to buffer any extra samples beyond
> 1024, and make them up later when fewer than 1024 samples arrive).

> Anyway, I have a feeling it's a lost cause to connect Jack and AMDTP
> without using some kind of internal buffer.

It looks like that is going to be the only way to do it :/

>  The easiest way to do this
> is just memcpy() samples in or out of a buffer when Jack needs them,
> and have the rawiso callbacks copy in or out of the buffer when they
> execute. (you can do this in a single thread). A more efficient but
> also more complex approach would be to use the rawiso DMA buffer
> itself as your "internal buffer." In order to do this you will need
> the ability to queue and de-queue isochronous packets at will, which
> is not currently supported in rawiso but is planned for the future.

Cool.  I'll look at buffering stuff up for the moment then, and later
see about the arbitrary queue/de-queue.


> buf_packets is the *total* number of packets in the DMA buffer. If you
> wait until buf_packets are available then you'll have drained the
> buffer completely, so obviously it will underflow!
> 
> The xmit callback will come every irq_interval packets. (irq_interval
> is the last parameter to raw1394_iso_xmit_init()). You can set
> irq_interval anywhere from 1 packet up to half the size of the entire
> buffer (half of buf_packets, which is the default value). Lower values
> will give you less latency, at the cost of increased CPU usage.
> 
> Note that irq_interval is a lower bound - you'll never see an xmit
> callback with fewer than irq_interval packets available, but you may
> see a callback with more than irq_interval packets. (this can happen
> if the IRQ handler is delayed for some reason, such as interrupts
> being disabled for too long by the kernel)

Cool.  That clears up my misunderstanding, cheers.

Bob

-- 
Bob Ham <rah@bash.sh>




