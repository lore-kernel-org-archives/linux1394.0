Subject: Re: rawiso 2.4 backport / ioctl stuff
From: Bob Ham <rah@bash.sh>
In-Reply-To: <20030311124728.A5981@morpheus>
References: <20030302202712.A2204@morpheus>
	 <1046692568.10526.58.camel@insanity.tek.net>
	 <20030303081230.A3238@morpheus> <1046802721.8603.81.camel@insanity.tek.net>
	 <20030304141059.A6407@morpheus>
	 <1046816608.8609.157.camel@insanity.tek.net>
	 <20030305001830.A7323@morpheus>
	 <1047399839.10181.204.camel@insanity.tek.net> <"from rah"@bash.sh>
	 <20030311120226.A5821@morpheus>  <20030311124728.A5981@morpheus>
Message-Id: <1047416917.10173.300.camel@insanity.tek.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 11 13:09:27 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

On Tue, 2003-03-11 at 17:47, Dan Maas wrote:
> After doing some thinking, there may actually be some hope for
> directly connecting Jack with AMDTP...
> 
> In the transmitter, it *should* be possible to send equally-sized
> blocks of samples, as long as they are an even multiple of the
> transmission rate. e.g. at 44.1KHz, that's 44100/8000 samples per
> cycle, or 5 and 41/80 samples per cycle. If you set up a block size
> (irq_interval) of 80 cycles, you could send precisely 441 samples on
> every callback (as long as the interrupt comes in fast enough). 48KHz
> is even better, since 48000/8000 equals exactly 6 samples per
> cycle. So 48KHz audio *could* be sent in lock-step at cycle
> granularity.

This could help.  Jack is supposed to constrain the number of frames per
period to 2^N, as I said.  Fortunately, I don't think this is enforced
in the code yet.  It might be possible to specify two modes; one with
period_size == sample_rate/cycle_hz and another where period_size == 2^N
and buffering is used.

And just to be clear, as Mark has brought up on the jack list, we've
been banding about the terms "packet", "sample" and "frame" a lot
without any clear definition.  I'm assuming that "sample" means what it
always means, just a measurement of amplitude at a particular point in
time.  A "packet" I'm assuming is one iso packet that will get
transmitted and recieved as one whole thing over the 1394 bus.  A
"frame" is a collection of samples for a number of audio channels, all
for the same point in time.  And to continue that, a "period" is a
collection of consecutive frames covering a space in time.  With jack
the period size (the number of frames per period) is constant and
(strictly speaking) should have a value 2^N.

I'm confused by the packet business.  How much data can a packet
contain?  I was working on the assumption that a packet would contain
either a single frame (one sample for each audio channel going over the
iso channel) or a whole period.  Above, you say "If you set up a block
size (irq_interval) of 80 cycles, you could send precisely 441 samples
on every callback".  I'm assuming you mean we can send 441 packets per
callback, with the packets containing a single frame each.  That would
make the period size 441, and the size of each packet would be
sizeof(sample_t) * number_of_audio_channels_per_frame.  Is this correct,
or am I hoping for too much? :)

> I am not as sure about the receiver. Whether or not the receiver can
> work this way depends on how smoothly AMDTP devices packetize their
> audio. 

> But, if you don't care about inter-operating with AMDTP transmitters
> other than your own Linux code, then you could just trust the
> transmitter to operate ideally... :)

Well, my original "brief", if you like, was to get two jack graphs on
different machines sending data to each other as cheaply as possible. 
Obviously, if we can make 61883 devices speak to jack graphs as well,
all the better, but for the moment jack interoperation is my main goal
:)

Bob

-- 
Bob Ham <rah@bash.sh>




