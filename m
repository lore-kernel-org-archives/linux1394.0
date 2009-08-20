Message-ID: <006101ca213c$bd127be0$9c03b988@ampex.com>
From: "Li-Juen Hwang" <lwen@ampex.com>
References: <E9997295-B4B9-413F-978F-474BFDB571B5@mhlabs.com><B2F9F0B8-422D-40DA-96EB-9556D7C5D2D6@mhlabs.com><4A8905F9.4010806@s5r6.in-berlin.de><9BCBDF1E-73FE-4A77-9BEB-95289E10D1F7@mhlabs.com><4A896409.3090803@s5r6.in-berlin.de><F89CDEE1-E5FA-45D7-8231-F3205D371B32@mhlabs.com>
	<4A89B241.7000004@s5r6.in-berlin.de>
Subject: performance of 1394b OHCI
Date: Wed, 19 Aug 2009 19:20:08 -0700
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=original
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

    Who has experience of sending Asynchronous packets
    on 1394b OHCI? and if you do, what is the performance
    of Link layer that you observed?

    Our Link layer vendor shows only around 40MB/sec. From the bus
    analyzer, we noticed that for each back-to-back  4K bytes
    (max payload size for 1394b) transfer there was a gap of
    about 45uS between them, and was very consistant.

    When we asked them for the reason of big gaps, they
    said they have to DMA the packet one by one in a
    "store-and-go-and-acknowledged" fashion to quarantee
    error free transmission (or to avoid re-send the packets
    in case errors occurs.) To descrease the gap, they suggested
    to reduce the FIFO size and they claimed they've seen
    77MB/s achieved with 910-byte FIFO size and 11us
    for the gaps. We then tried sending 1K packet than
    4K, but we saw poorer performance. The gap is still
    as big as 45us.

    We suggested them do double buffer to pipeline the
    transmission, they said OHCI requires async context
    has to wait for the acknowledge to be able to update
    the status word in the descriptor before it advances to
    the next descritptor. To improve performance, they
    will need to do "out of order" transmission mechanism.

    I cannot make sense out of their explainatiion. I'd like
    to ask them if they implement AT pipelining (not out-of-order
    pipelining) but i don't know how to argue becuase OHCI
    does not elaborate on AT pipeline. It (OHCI Release 1.1)
    even confuses me by saying
    "the AT DMA prefecthes descriptor blocks and packet
    data and provides the next-in-line prefetched packet to the
    Link only when it receives transmit status that retries the
    current AT packet" (7.7 AT Pipelining page 83)
    So, AT sends prefetched packet only when the peer is busy
    and we should retry?

    What i'd like to know are
    1. if anybody have async performance data at Link layer for me to 
reference?
    2. does OHCI mandate Link layer sending and waiting for ack one packet
        a time?

    Thanks much.


    Li-Juen


 




