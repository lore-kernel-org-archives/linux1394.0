Subject: Re: IRQ rate for DV
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <Pine.LNX.4.44.0210251655371.1740-100000@jeckle.adv>
References: <Pine.LNX.4.44.0210251655371.1740-100000@jeckle.adv>
Message-Id: <1035562957.2102.117.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 09:30:01 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthew Spencer <mxs@adv.sonybpe.com>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2002-10-25 at 11:59, Matthew Spencer wrote:
> 
> Just a quick note before I'm off for the weekend, I've now managed to get 
> full rate DV out (using the simple patch to reduce the IQ rate).  It 
> seemed that issuing the command:
>   cat /dev/dv > dump.dv
> was the source of the problem as it only uses a 1k input buffer.  This 
> 
I don't believe this is full solution. There is not just an IRQ rate
issue as my system is very capable of handling the IRQ rate. The primary
issue I am addressing is that the switch from an inline irq handler to a
tasklet resulted in a latency in the processing of the incoming packets.
Without enough buffering, this causes packets to be dropped resulting in
poor capture quality with no quantitative feedback (in the status
ioctl). 

I have thought about the possibility of using separate CIP header and
payload buffers. The only real advantage of this would be to be avoid
memcpy and allow straight DMA writing to user space thru mmap. However,
that does not deal with waiting for a start-of-frame packet. I could 
handle that in the read() op, but not in the ioctl/mmap mode of
operation. The result would be a change in behavior of dv1394.
Unfortunately, that is not an option at this point. dv1394 is simply
being fixed for kernel 2.4.20 release. Thereafter, Ben Collins has
indicated that the linux1394 will make a frozen, stable 2.4 branch. In
the 2.6/3.0 kernel, dv1394, video1394, mpeg1394, and amdtp? will be
legacy/deprecated drivers, and new effort will go into raw1394 iso.

I will try to finish up my work on dv1394 this weekend, and then I'll
let you know if I need some help or a patch to see what you are doing.





