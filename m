From: Bernhard Brunner <brn@iis.fhg.de>
Subject: Re: raw1394 dropping packets without notice
Message-ID: <g8lngvorhnmqbo3cugihfqsrc3keboi1gf@4ax.com>
References: <edr8gv46tbr7qphu4fioib5snj43f8au3a@4ax.com> <20030703234431.A1851@morpheus> <migigv48dv8fof8nab8u8jkgmjemherars@4ax.com> <20030707114658.A7538@morpheus>
In-Reply-To: <20030707114658.A7538@morpheus>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  9 03:36:10 2003
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, 7 Jul 2003 11:46:58 -0400, you wrote:

>> So what I suspect is that after the buffer is full, no further
>> interrupts are generated and therefore no overflows show up.  Is
>> this intended behaviour?
>
>Not really... The overflow should show up as soon as you release some
>space in the buffer, which will re-start the DMA engine.
Obviously it doesn't.
To be sure, I introduced a global counter into libraw that is
incremented whenever an overflow is detected and never gets reset. It
stayed at zero all the time.
Intrigued by the post of Alex, I changed my code to use buffer_fill
mode instead of packet_per_buffer and the situation changed
dramatically. Now my counter work as expected, I see dropped packets
within the handler and -strangest of all- the CPU load goes down from
80% to about 15%.=20
Sometimes I still observe a certain amount of lost packets that are
not indicated, but until now I couldn't exactly reproduce the
conditions causing this behaviour.=20=20=20

...
>> I calculated the number of buffers by dividing the expected bitrate
>> (12 MBps) by the size of one received packet packet (512 bytes). So I
>> would even need about 12000 buffers. However with this packet size a
>> data rate of 12 MBps should not possible by 1394 standard. So the
>> sending device seems to operate out of spec and produce even more than
>> one packet per cycle (because I can really see a data rate of 12
>> MBps).=20
>> How is this possible at all?
>> Could that even be the reason for the performance problem on the
>> receiving side?=20=20=20
>
>This is strange. Perhaps the sending device transmits one packet on
>some cycles and no packets on others? Do you have any control over the
>sending device, or is it manufactured elsewhere?
I can't control the sending device myself, but I'm in contact with the
developers. I've looked at the cycle count for each packet and it
obviously sends three packets within the same cycle.=20

>
>The most common way to use isochronous 1394 is to send exactly one
>packet per cycle. The packet should always contain a header, but it
>doesn't need to contain any data payload. This way you can detect
>overflows immediately because there is one packet per cycle, and you
>can send more or less data with each packet to achieve the proper bit
>rate.
The problem here is that the sending logic is mostly hardwired. As far
as I know, the sending of a packet is triggered by a hardware-FIFO
reaching a certain fill level. So the packet size has to remain always
the same. I have to check whether it is possible to generate a dummy
packet if not enough data have accumulated within one cycle.

Best regards,=20
Bernhard



