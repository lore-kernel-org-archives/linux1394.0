From: Bernhard Brunner <brn@iis.fhg.de>
Subject: Re: raw1394 dropping packets without notice
Message-ID: <migigv48dv8fof8nab8u8jkgmjemherars@4ax.com>
References: <edr8gv46tbr7qphu4fioib5snj43f8au3a@4ax.com> <20030703234431.A1851@morpheus>
In-Reply-To: <20030703234431.A1851@morpheus>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul  7 03:26:08 2003
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

Hi Dan,=20
On Thu, 3 Jul 2003 23:44:31 -0400, you wrote:

>
>I think I know what might be happening... Originally, the rawiso
>reception code checked the timestamps of successive packets to detect
>overflows. But I removed this check because some users don't expect to
>receive a packet on every cycle, and were seeing spurious overflow
>flags.
Ok, but from the source code I expected the overflow count to
increment when the DMA buffer gets full. This obviously doesn't
happen. So what I suspect is that after the buffer is full, no further
interrupts are generated and therefore no overflows show up.
Is this intended behaviour?=20
>
>I assume you are expecting a packet each cycle? If so, try checking
>that the cycle number of each packet is equal to the cycle number of
>the previous packet plus one (mod 8000). This should provide better
>underflow detection. (it is my intention to make rawiso reception
>fully "bullet-proof" - if the underflow flag is zero and the cycle
>number matches, then there should be a guarantee of zero dropped
>packets).
Thanks, I will try this.

>
>> I actually need to buffer data for about half a second. This would
>> require about 8000 buffers at the speed I'm using.
>
>Are you sure? All ISO speeds operate at 8000 packets/sec. 1/2 second
>corresponds to a buffer of 4000 packets.
Hmm, that's a point.=20
I calculated the number of buffers by dividing the expected bitrate
(12 MBps) by the size of one received packet packet (512 bytes). So I
would even need about 12000 buffers. However with this packet size a
data rate of 12 MBps should not possible by 1394 standard. So the
sending device seems to operate out of spec and produce even more than
one packet per cycle (because I can really see a data rate of 12
MBps).=20
How is this possible at all?
Could that even be the reason for the performance problem on the
receiving side?=20=20=20


>
>> increase the number of buffers, I observe a significant increase in
>> system load, that is apparently caused by the 1394 drivers.  On a
>> 1.6 GHz machine that's about 20% CPU load for 1000 buffers, but
>> nearly 70% for 8000 buffers. This can't be normal or is it?
>
>I would not expect this behavior. With irq_interval=3D1, you are getting
>an interrupt for each packet. The size of the buffer should not
>matter...
>
>A very large buffer might reduce the amount of free RAM to the point
>where your program goes into swap - do you know if this is happening?
No, there's definitely no swapping involved.

>
>Also, how complex is your recv handler? A "null" receive handler
>should take <10% of the CPU on a fast machine. But if your receive
>handler requires a lot of computation, it might cause the CPU to
>thrash as more and more packets build up.
The handler is very simple. It basically does nothing but copy the
data out of the DMA buffer into a rather large application buffer.
I also replaced my handler routine by an empty one and the difference
was less than 5%.
>
>You might be able to use a smaller rawiso buffer if you copy packets
>into a buffer of your own. Although this is not as ideal as zero-copy
>reception, it may be more convenient to maintain your own buffer and
>use the rawiso buffer to feed it. (this is how my DV recording and
>playback code works - there is a large buffer for disk I/O of DV
>frames, which feeds a much smaller rawiso buffer).
>
That's excactly what I do, because I can't perform any real work
before I have a contiguous blocks of about 2 MB size.

Best regards,=20
Bernhard



