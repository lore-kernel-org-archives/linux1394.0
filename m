Subject: Re: FW: Re: dv1394 code question
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <BAY101-F41F09A4F5318FD6CA0B255FDAE0@phx.gbl>
References: <BAY101-F41F09A4F5318FD6CA0B255FDAE0@phx.gbl>
Message-Id: <1103254902.13515.234.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec 16 19:50:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ming lei <lei_ming@hotmail.com>
Cc: Dan Maas <dmaas@maasdigital.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

You asked very good questions that shows you are starting to really
understand this code. I think a high level explanation will answer your
questions. First, the code at 893-894, receive_packets(), merely
establishes the _initial_ state of the DMA "program" with respect to
interrupts and Z. The code in ir_tasklet_func() then continually
maintains the program. The key to understanding this is in the full
answer to question #1...

It is best to think of the DMA program (descriptor chain) as a virtual
circular chain with a moving, broken link. The IR tasklet function looks
at potentially all descriptors in the chain. But the chain has no static
beginning and end. It begins at the natural beginning on the first
iteration, and stops when the DMA engine indicates it has finished
(xferStatus = 0). On the next iteration of ir_tasklet_func, it starts
processing from where it left off. 

Therefore, the code maintains a "cursor" -- video->current_packet. It
also maintains a cursor within the DMA program, in the form of "Z=0," to
signal end-of-chain to the DMA. Without it, the DMA will keep receiving
and overrun the point where you last finished processing
(video->current_packet). Therefore, I also request an interrupt when DMA
hits Z=0 so we can process received packets as soon as possible in order
to catch up and starting receiving packets again. Without all of this,
you can receive video frames out of order. The DMA engine may overrun
your internal cursor, but not filling all of the buffers such that on
the next iteration you start processing newer packets, and after you
caught up with where DMA left off, you then start processing older
packets!

Therefore, lines 2380 and 2381 maintain this "DMA cursor." But you see,
by itself, it actually leaves a "trail" of cursors. Consequently, the
lines 2388-2392 clean up after the "trail of cursors" since it applies
to the previous descriptor. It reapplies the same irq interval as the
initial receive_packets() function and relinks the chain (Z=1). When it
falls out of the loop, it then leaves a broken link on a single
descriptor in the chain at our cursor position.

Note, however, this is not perfect, and I have still seen image
corruption due to some overrun condition due to too much latency in the
userspace capture program. I have not taken interest in fixing it
because it is quite easy to address in userspace and because we have
moved on to a new raw1394-based API that I really like.

I hope that helps. I find visualisation helps :-)

On Thu, 2004-12-16 at 02:06 +0000, ming lei wrote:
> Hi Dan,
> 
> I have two questions after researching dv1394 code for linux2.4.21, the link 
> is:
> http://lxr.linux.no/source/drivers/ieee1394/dv1394.c?v=2.4.21
> 
> The other Dan answered my first question, but leave the second question to 
> you because you are more familiar with that code. Please check QUESTION #2 
> in email below and give me some thoughts if you can.
> 
> Thanks
> Ming
> 
> 
> From: Dan Maas <dmaas@maasdigital.com>
> To: ming lei <lei_ming@hotmail.com>
> Subject: Re: dv1394 code question
> Date: Tue, 14 Dec 2004 16:51:57 -0500
> 
>  > Thanks last time for answering me questions. Again I have a question
>  > regarding dv1394 code. Right now I am trying to pass the DV data
>  > inside the kernel to dv1394 so I try to make zero copy possible with
>  > dv1394 driver.
> 
> It is probably easiest to simulate a user-mode process and use the
> standard mmap() interface, which is zero-copy already. (I would
> question whether you really want to pass video around in kernel
> code, but I'll leave that decision to you).
> 
> QUESTION#1
>  > in ir_tasklet_func() line 2380 and line 2388-2391 interrupt first
>  > turn off for the current_packet and then turn on/off for one before
>  > it depending on the prev_i is 0/250/500/750/... or not. If there is
>  > line 2388-2390 seting the interrupt bit, does line 2380 seem
>  > redundant except when the for loop goes to the last one?
> 
> I think line 2380 is necessary for all packets, in order to detect
> underflow. The final packet in the DMA chain must *always* have its
> interrupt bit set - otherwise the card might underflow without sending
> an interrupt.
> 
> When a new packet is linked to the end of the DMA chain, the interrupt
> bit for the previous packet is usually disabled, so we don't cause an
> interrupt on every packet during normal reception.
> 
> QUESTION#2
>  > Another question is: why need to go over these lines each time
>  > ir_tasklet_func got called? Does the line 893-894 in
>  > receive_packets() already set up interrupt for every receive packets
>  > in the DMA chain? I dont understand why the code need to set up
>  > interrupt for every receive packets each time SOFTIRQ got called.
> 
> I am not sure whether it is really necessary to reset the interrupt
> flags on reception. (I didn't write the reception code - Dan Dennedy
> did - so I'm not as familiar with it. You might ask him -
> dan@dennedy.org). I do know that it is vital for the last packet in
> the current DMA chain to always have an interrupt flag.
> 
> Regards,
> Dan
> 
> 




