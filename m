Subject: Re: rawiso 2.4 backport / ioctl stuff
From: Bob Ham <rah@bash.sh>
In-Reply-To: <20030311180923.C6441@morpheus>
References: <20030303081230.A3238@morpheus>
	 <1046802721.8603.81.camel@insanity.tek.net> <20030304141059.A6407@morpheus>
	 <1046816608.8609.157.camel@insanity.tek.net>
	 <20030305001830.A7323@morpheus>
	 <1047399839.10181.204.camel@insanity.tek.net>
	 <"from <20030311120226.A5821@morpheus> <20030311124728.A5981@morpheus>
	 <1047416917.10173.300.camel@insanity.tek.net>
	 <20030311180923.C6441@morpheus>
Message-Id: <1047432326.10180.424.camel@insanity.tek.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 11 17:26:15 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Mark Knecht <markknecht@attbi.com>, Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

On Tue, 2003-03-11 at 23:09, Dan Maas wrote:
> But at 44.1KHz, each isochronous packet needs to contain, on average,
> 5.5125 (44100/8000) samples per channel.  Since you must send a whole
> number of samples, the way you achieve this is to send some packets
> with 5 samples and some packets with 6 channels.

> To make a long story short:
> 
> transmitter - any sampling rate that is evenly divisible by 8000 will
> allow you to send packets that all contain an even number of samples
> per channel. A sampling rate that is not divisible by 8000 will
> require the samples to be distributed non-uniformly among packets.
> 
> receiver - no guarantee about the distribution, other than the
> long-term average. You have to use a buffer to smooth out the incoming
> stream.

That's cool, I can see how that works.  It means that if jack is using a
period size matched to the cards' interrupts, it'll only be able to use
sample rates exactly divible by 8000.  Otherwise, there'll need to be
some buffering done.  That narrows down (semi-) synchronous jack
operation to the common sample rates of 48, 96, 176 and 192 KHz, with
period sizes of 6, 12, 18 and 24 respectively.  To increase the period
size, you just increase the irq_interrupt value and extend the number of
packets that you send by buffering them up.  The buffer here will be a
different kind of buffer to the asynchronous buffering (used when there
the 1394 is a jack client rather than a driver); here the buffer is just
a holder for the data in order for the event that generated the data
(ie, the process callback from the interrupt) to be dealt with by the
card.  This is in contrast to the asynchronous buffer where there'll be
two different kinds of events happening, the jack callback and the 1394
transmit callback.  Here, the buffer is acting as a bridge between two
different systems, one driven by a soundcard interrupt and one driven by
the ohci interrupt.  Of course, the jack driver should also be able to
operate in an asynchronous mode in order to satisfy the period_size ==
2^N constraint, in which case it would operate similarly to the client
mode, but with a synchronisation mechanism between the wait function and
the 1394 transmit/recieve code that gets signalled when the appropriate
buffer conditions are met.  So, I reckon a summary is in order:

Synchronous jack driver:
  The sample rate is one of 48, 96, 176 and 192 KHz
  The period size is (sample_rate/cycle_freq) * irq_interrupt
  The period size is constant, and doesn't satisfy period_size == 2^N
  The jack graph is driven from the ohci card's interrupt

Asynchronous jack driver:
  The sample rate is arbitrary
  The period size is constant, arbitrary and can satisfy
    period_size == 2^n
  There is a buffer between a 1394 thread and the jack thread
  The jack graph is driven by a notification from the 1394 thread that
    the appropriate amount of data has been/can be buffered

Asynchronous jack client:
  Similar to the asynchronous driver, except the graph is driven by the
    soundcard's interrupt and if there's a buffer under/overrun, things
    have gone wrong and (probably) the client will be dropped from the
    graph
  

I *think* that should be right; tell me if I'm not :)

Phew :)  Somewhere to head towards now :)  I think the biggest head
banger in this is that the wait function isn't just waiting anymore,
it'll be actively participating in the transmitting of the data from the
last jack graph processing.  This is straying quite far from how jack
works at the moment.

Of course, none of this is taking into account the fact that we're
probably (well, almost definately :) going to have to synchronise a jack
graph using a 1394 driver with a jack graph using an alsa driver. 
That's going to need some clock on the 1394 side and a synchronisation
scheme, probably 61883's SYT jazz.  Lots of fun to come yet :)

Bob

-- 
Bob Ham <rah@bash.sh>




