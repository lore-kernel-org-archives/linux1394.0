From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: rawiso 2.4 backport / ioctl stuff
Message-ID: <NDBBLGIKBJENLAMOLFHGEENLBKAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-reply-to: <20030311124728.A5981@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 11 10:55:14 2003
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>, Bob Ham <rah@bash.sh>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>


> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Dan
> Maas
> Sent: Tuesday, March 11, 2003 9:47 AM
> To: Bob Ham
> Cc: Linux 1394 Mailing List
> Subject: Re: rawiso 2.4 backport / ioctl stuff
>
>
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

You're very much on the right track, but it would only be that easy if all
of the units (sound cards and 1394 controllers) were actually running from
the same physical clock. Pro recording studios do this, using (most often) a
technology called 'Word Clock', but we cannot since the 1394 controllers do
not allow an external clock. (My RME sound cards do. Sound Blasters do not.)

This goes directly back to the email I wrote to Mathias Sundman earlier
about the frequency of crystals. No two 44.1KHz crystals actually run at the
same speed. There is a tolerance, which is actually specified in the 1394
specs as +/- 100ppm. This means that one 1394 controller can run at 8000.8
interrupts per period, and the other can run at 7999.2 interrupts per
period. (Hope I got the math right - (8000/1E6)*100 == +/- 0.8)

Said another way, if you listened to CDs being played on two separate CD
players, they will not be at exactly the same pitch.

MPEG 'display units' handle this in an inventive way - they actually look at
the rate the data arrives (over the 1394 bus) and build an internal clock
based on the average rate that certain packets arrive. This means that on
the transmitting end the system's clock is essentially embedded in the rate
the packets are transmitted, and on the receiving end the system has to run
it's clock in synch with this.

There is nothing about 1394 that stops this from happening. MPEG can and is
transmitted across 1394, and then the MPEG display unit figure out what rate
to run at.

I think the equivalent, in the Jack world, is that the Jack clock may need
to sync with the reception rate of certain packets, and not with the rate
the sound card is running at.

That said, the underlying 1394 clock should have nothing to do with this
really. AMDTP must insert empty packets to soak up the differences in
frequency, if the system is going to work to spec in the real world.


>
> I am not as sure about the receiver. Whether or not the receiver can
> work this way depends on how smoothly AMDTP devices packetize their
> audio. It would be great if all AMDTP hardware matched the true
> theoretical transmission rate using a repeating set of packet sizes
> that has the lowest possible period (80 cycles at 41KHz and 1 cycle at
> 48KHz). If so, then the receiver could work in lock-step like the
> transmitter... However, I wouldn't count on this unless I could test
> actual AMDTP hardware to see if it transmits at the ideal period. An
> extra sample here or there would screw up the sync; you'd need a
> buffer (as described in my previous email) in that case. (for what
> it's worth, the DV and MPEG-2 devices I have do *not* operate as ideal
> transmitters - they do match the long-term average rate, but their
> packetization has an irregular period).
>
> But, if you don't care about inter-operating with AMDTP transmitters
> other than your own Linux code, then you could just trust the
> transmitter to operate ideally... :)

Yep, this is my understanding. (61883 must check packet consistency
though...)

>
> Regards,
> Dan
>
>
> -------------------------------------------------------
> This SF.net email is sponsored by:Crypto Challenge is now open!
> Get cracking and register here for some mind boggling fun and
> the chance of winning an Apple iPod:
> http://ads.sourceforge.net/cgi-bin/redirect.pl?thaw0031en
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
>





