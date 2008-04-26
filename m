Message-ID: <48136F4C.4030703@joow.be>
Date: Sat, 26 Apr 2008 20:07:08 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: problems about RAW1394_DMA_PACKET_PER_BUFFER in iso transmission
References: <c884160d0804251053x2e2fe5adp5cec5a78e5b11e44@mail.gmail.com>
In-Reply-To: <c884160d0804251053x2e2fe5adp5cec5a78e5b11e44@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?5Lqm6ZOu6ZmI?= <yizheng.chen@gmail.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

亦铮陈 wrote:
> Dear all:
> I encounter a problem in iso transmission:
> I want to use 1394 for the real-time communication between two PCs use
> iso transmission. So it's desirable that the receiver should deliver
> the packet received as soon as possible. In this case, should I use
> the "RAW1394_DMA_PACKET_PER_BUFFER" instead of
> "RAW1394_DMA_BUFFERFILL" for raw1394_iso_recv_init? But the PC which
> is the receiver makes "di, di" sounds while receiving packets, and the
> contents of the packets displayed  are strange characters when using
> "RAW1394_DMA_PACKET_PER_BUFFER". I do not have this problem when using
> RAW1394_DMA_BUFFERFILL.
> I also try to use "raw1394_iso_recv_flush" each time in the main
> cycle, and set the number of packets to be buffered to 1 in the
> raw1394_iso_recv_init when using RAW1394_DMA_BUFFERFILL. But it seems
> useless: e.g., the sequence number of the packet in the receiver
> (displayed in the receive handler) always lags 10~100 behind of that
> in the sender (displayed in the raw1394_iso_xmit_writes).
> My packet size is less than 100 bytes. I doubt the problem is due to
> the wrong parameters set in the function? Could anyone please give me
> some advice? Thanks very much!

Have you considered the fact that the transmitted packets are queued a 
certain number of cycles in advance? If you print the cycle number in 
the transmit handler, that is at least 10 cycles in advance.

Greets,

Pieter



