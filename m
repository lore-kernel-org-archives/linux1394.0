From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <006101ca213c$bd127be0$9c03b988@ampex.com>
Subject: Re: performance of 1394b OHCI
References: <E9997295-B4B9-413F-978F-474BFDB571B5@mhlabs.com><B2F9F0B8-422D-40DA-96EB-9556D7C5D2D6@mhlabs.com><4A8905F9.4010806@s5r6.in-berlin.de><9BCBDF1E-73FE-4A77-9BEB-95289E10D1F7@mhlabs.com><4A896409.3090803@s5r6.in-berlin.de><F89CDEE1-E5FA-45D7-8231-F3205D371B32@mhlabs.com>
	<4A89B241.7000004@s5r6.in-berlin.de>
	<006101ca213c$bd127be0$9c03b988@ampex.com>
Message-Id: <CB86BE0B-171F-450E-95D4-ADB6B79939FE@mhlabs.com>
Mime-Version: 1.0 (Apple Message framework v936)
Date: Thu, 20 Aug 2009 00:00:10 -0400
Content-Type: text/plain; charset="UTF-8"; delsp=yes; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Li-Juen Hwang <lwen@ampex.com>
Cc: linux1394-devel@lists.sourceforge.net


>    When we asked them for the reason of big gaps, they
>    said they have to DMA the packet one by one in a
>    "store-and-go-and-acknowledged" fashion to quarantee
>    error free transmission (or to avoid re-send the packets
>    in case errors occurs.) To descrease the gap, they suggested
>    to reduce the FIFO size and they claimed they've seen
>    77MB/s achieved with 910-byte FIFO size and 11us
>    for the gaps. We then tried sending 1K packet than
>    4K, but we saw poorer performance. The gap is still
>    as big as 45us.

I think that you misunderstand their recommendation. They are not=20=20
recommending using smaller packets, rather they are recommending=20=20
adjusting the FIFO transmit threshold in the OHCI so that the OHCI=20=20
begins transmitting before the entire packet has been loaded into the=20=20
FIFO.

For example, see page 3=E2=88=9218 of the TI tsb82aa2b datasheet <http://fo=
cus.ti.com/lit/ds/symlink/tsb82aa2b.p=20
df>, in particular the atx_thresh bits.

The point is that (at least on that device) you can make the OHCI=20=20
start transmitting an Async packet before the DMA has completely=20=20
loaded it into the async transmit FIFO -- but the PCI DMA has to be=20=20
able to supply the rest of the packet before the FIFO runs out of=20=20
quads, or you will get an underrun.

>    I cannot make sense out of their explainatiion. I'd like
>    to ask them if they implement AT pipelining (not out-of-order
>    pipelining) but i don't know how to argue becuase OHCI
>    does not elaborate on AT pipeline. It (OHCI Release 1.1)
>    even confuses me by saying
>    "the AT DMA prefecthes descriptor blocks and packet
>    data and provides the next-in-line prefetched packet to the
>    Link only when it receives transmit status that retries the
>    current AT packet" (7.7 AT Pipelining page 83)
>    So, AT sends prefetched packet only when the peer is busy
>    and we should retry?

No -- it seems that it is saying that it can prefetch the next packet,=20=20
but it cannot transmit it until it has gotten an acknowledge on the=20=20
current packet -- either ack or retry. The out-of-order that it is=20=20
talking about in the spec is to not hold up following packets if the=20=20
current packet is being retried.

On some of the TI Links, you need to enable out-of-order at transmit.

What LLC are you using?

>    What i'd like to know are
>    1. if anybody have async performance data at Link layer for me to
> reference?
>    2. does OHCI mandate Link layer sending and waiting for ack one=20=20
> packet
>        a time?

Are you using the Linux OHCI Firewire stack, or do you have your own=20=20
driver for the OHCI?

Best regards,

B.J. Buchalter
=09





