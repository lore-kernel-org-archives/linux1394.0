From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: Minimize the latancy of DVTS
Message-ID: <NDBBLGIKBJENLAMOLFHGMELLBIAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <1046279403.12562.494.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 10:49:01 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>, Mathias Sundman <Mathias.Sundman@sungard.se>
Cc: Dan Maas <dmaas@maasdigital.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

>
> You need to understand that the cycle timer register is a 32 bit value
> that contains 7 bits of cycle seconds, 13 bits of cycle count (8khz),
> and 12 bits of *cycle offset*. cycle offset is not the same as SYT
> offset. The spec says the CIP header timestamp contains the lower 4 bits
> of the current cycle count and cycle offset plus the SYT offset. If you
> look at video1394, you will see that it expects a large number for SYT
> offset expressed in cycle offset units, and it overflows thereby
> incrementing cycle count. On the other hand, dv1394 and dvout.c do not.
> They expect SYT offset expressed in cycle count units, and always leave
> the cycle offset portion set to 0.
>
> I was shocked to see this when I first analysed the difference; however,
> dv1394 works better at transmission than the userspace + video1394
> approach! I have equipment that does not work at all with video1394 and
> works quite nicely with dv1394. IEC 61883-2 says that SYT is the
> anticipated cycle count at the destination, and it is "somewhere"
> between 2 and 3 cycle counts. This means, there is some inherent
> ambiguity. Consequently, my belief is that cycle offset is so sensitive
> that leaving it at 0 is fine. dv1394 and rawiso have a good technique
> for minimizing the latency between when cycle time is read from OHCI,
> computed into SYT, and queued for transmission.
>

The Cycle Counter in a 1394 link is being run by a 24.576 MHz clock. The way
the count works on the Cycle Master is:

1) The Cycle_Offset portion counts at 24.576MHz up to 3071, and then goes
back to 0. This ratio is what sets the 125uS cycle time. (Do the math. It
actually works!) ;-)

2) The Cycle_Count portion increments on the Cycle_Offset rollover, and
counts to 7999, and then rolls over itself. This creates a 1 second point.

3) The Second_Count portion increments on the Cycle_Count rollover and
counts to 127 (7 bits) and then rolls over naturally.

In the Cycle Master, you do not know exactly when the Cycle Start packet is
gong to be sent. Async operation may still be happening on the bus, so the
Cycle Start packet is sent at the earliest time possible. All 3 portions of
the Cycle Start packet (Second_Count, Cycle_Count, Cycle_Offset) are the
values in the Cycle Master's Cycle Counter AT THE TIME the packet is sent.
This is supposed to be important to the non-Cycle Master devices, if they
follow the 1394 spec properly.

In the devices receiving the Cycle Start packets, (Cycle Slaves) they are
supposed to compare the time in their own Cycle Counters and update them
with the value received in the Cycle Start Packet. This is done in hardware
on the reception of every Cycle Start packet. The intention is to keep all
of the devices on the bus sync'ed very tightly to the value being sent by
the Cycle Master. If you think about it, it's an interesting idea. All the
devices on the bus should have the very same Cycle Count values AT THE TIME
_they_ receive the Cycle Start packets. This is interesting as they do not
receive the packets at the same time. (!!) ;-) Fun!

There are a couple of tricky parts to all of this:

1) As you say Dan, the Cycle Offset is mostly invisible to the human eye and
ear, as it represents a part of 125uS. You may well be able to throw it away
in most cases and not have any trouble at all. However, the hardware should
still be transmitting the value it had in its hardware at the time the
packet went out.

2) There is a miserable little part of the 1394 spec that says a Cycle Slave
must never appear to have time run backwards. This is not just being
respectful to Steven Hawking, but it a real problem. If the Cycle Slave's
clock is running faster than the Cycle Master's clock, then the Slave will
receive a value in the Cycle Start packet that is 'backward' from where it
happens to be in it's own hardware. To ensure that 'time does not run
backward' the Cycle Slave must hold it's timer value, but count time from
the received value, until it reaches the received value, and then it can
allow its timer to advance. Time never goes backward, but is can stand
still!

3) If you will consider the effects of a bus reset for a moment, the default
length being about 167uS (from memory) you will note that in the presence of
a bus reset may in fact eliminate 2 Cycle Start packets and hence not
transmit two cycles of data. In this case the stack has to decide what to
do. Does it throw the packets away? (Most common) Or does it work to put out
more data for a short period of time and catch up, assuming that buffering
on the receiver will take advantage of it? (Not common, but allowed.)

I have at time screamed and shouted around here about how the Linux 1394
stack was too free with it's ability to let the root device, and possibly
the Cycle Master change upon bus reset. This is the reason why. (The Cycle
Master is best placed at the root to ensure the most accurate time on a
cycle by cycle basis.)

I hope this might be helpful. I know there have been some questions here
recently. If I've made any mistakes here, I shall work to clean them up. I
hope having some of this in writing might be helpful to someone out there.

With best regards,
Mark





