From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso 2.4 backport / ioctl stuff
Message-ID: <20030311124728.A5981@morpheus>
References: <20030302202712.A2204@morpheus> <1046692568.10526.58.camel@insanity.tek.net> <20030303081230.A3238@morpheus> <1046802721.8603.81.camel@insanity.tek.net> <20030304141059.A6407@morpheus> <1046816608.8609.157.camel@insanity.tek.net> <20030305001830.A7323@morpheus> <1047399839.10181.204.camel@insanity.tek.net> <"from rah"@bash.sh> <20030311120226.A5821@morpheus>
Mime-Version: 1.0
In-Reply-To: <20030311120226.A5821@morpheus>; from dmaas@maasdigital.com on Tue, Mar 11, 2003 at 12:02:26PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 11 09:48:20 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bob Ham <rah@bash.sh>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

After doing some thinking, there may actually be some hope for
directly connecting Jack with AMDTP...

In the transmitter, it *should* be possible to send equally-sized
blocks of samples, as long as they are an even multiple of the
transmission rate. e.g. at 44.1KHz, that's 44100/8000 samples per
cycle, or 5 and 41/80 samples per cycle. If you set up a block size
(irq_interval) of 80 cycles, you could send precisely 441 samples on
every callback (as long as the interrupt comes in fast enough). 48KHz
is even better, since 48000/8000 equals exactly 6 samples per
cycle. So 48KHz audio *could* be sent in lock-step at cycle
granularity.

I am not as sure about the receiver. Whether or not the receiver can
work this way depends on how smoothly AMDTP devices packetize their
audio. It would be great if all AMDTP hardware matched the true
theoretical transmission rate using a repeating set of packet sizes
that has the lowest possible period (80 cycles at 41KHz and 1 cycle at
48KHz). If so, then the receiver could work in lock-step like the
transmitter... However, I wouldn't count on this unless I could test
actual AMDTP hardware to see if it transmits at the ideal period. An
extra sample here or there would screw up the sync; you'd need a
buffer (as described in my previous email) in that case. (for what
it's worth, the DV and MPEG-2 devices I have do *not* operate as ideal
transmitters - they do match the long-term average rate, but their
packetization has an irregular period).

But, if you don't care about inter-operating with AMDTP transmitters
other than your own Linux code, then you could just trust the
transmitter to operate ideally... :)

Regards,
Dan



