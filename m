From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: How can I help?
Message-ID: <20030606200547.B26957@morpheus>
References: <3EE127A8.8060204@goingware.com>
Mime-Version: 1.0
In-Reply-To: <3EE127A8.8060204@goingware.com>; from crawford@goingware.com on Fri, Jun 06, 2003 at 07:45:44PM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun  6 17:06:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Michael D. Crawford" <crawford@goingware.com>
Cc: linux1394-devel@lists.sourceforge.net

Thanks Michael.

Isochronous mode is just the transmission or reception of a continuous
stream of packets. Isochronous mode is different from ethernet or
asynchronous 1394 in that packets are transmitted at a fixed frequency
(8KHz) instead of on-demand. Each packet can contain a variable-size
payload, from zero bytes to several KB. DV video equipment uses this
mode to transmit video data in real-time.

>From the driver's point of view, using isochronous mode is basically
programming a simple DMA engine. The user program hands you packets,
which you place on a queue for transmission (the "queue" is really a
linked list of DMA commands that tell the PCI card where to read the
data for each packet). As packets are transmitted you clean up the
queue and ask for more packets. On the reception side, you take the
incoming packets from the bus (in response to interrupts from the PCI
card), and deposit them in a queue for the user program to pick
up. Most of these operations are abstracted in a hardware-neutral API,
in iso.h and iso.c. The driver-specific code is composed of a few
callbacks to queue or de-queue packets, and start or stop the DMA
transmission.

The hardware-netural isochronous API is made available to user-space
programs via a library called libraw1394. I've written many programs
that use this interface, which you could use as examples to test the
system.

If/when you do decide to move forward with this, I can give you 
more detailed instructions.

Regards,
Dan


* Michael D. Crawford (crawford@goingware.com) wrote:
> Dan's suggestion that I do the PCILynx implementation of rawiso sounds like it 
> should work for me.
> 
> Someone else suggested I do 1394b.  I expect I could help with that, but it's 
> probably best that I wait until I've done something else so I'm more familiar 
> with the overall code.  I do have a 1394b disk drive bridge though.
> 
> I've never worked with isochronous mode before but I expect I can figure it 
> out.  I don't have a DV camera (yet!).  I do also have a Belkin OHCI card I 
> could use for loopback testing.
> 
> I'll need to either get my Cardbus to PCI adapter configured on my desktop PC, 
> or get Linux installed on my blue & white Mac to be able to use PCILynx on 
> Linux.  I'll try to do one of them next week.  I have a laptop with cardbus but 
> my wife uses it most of the time - she wouldn't be happy if I took it away 
> except maybe for a little testing.
> 
> If I can use a cardbus card on my desktop mac then I can still use my blue & 
> white to snoop with firebug.
> 
> Mike
> -- 
> Michael D. Crawford
> GoingWare Inc. - Expert Software Development and Consulting
> http://www.goingware.com/
> crawford@goingware.com
> 
>       Tilting at Windmills for a Better Tomorrow.
> 
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by:  Etnus, makers of TotalView, The best
> thread debugger on the planet. Designed with thread debugging features
> you've never dreamed of, try TotalView 6 free at www.etnus.com.
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel



