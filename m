From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: new rawiso problems/bugs
Message-ID: <20030630165308.A27830@morpheus>
References: <24111.1056962266@www65.gmx.net>
Mime-Version: 1.0
In-Reply-To: <24111.1056962266@www65.gmx.net>; from a.neundorf-work@gmx.net on Mon, Jun 30, 2003 at 10:37:46AM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 30 13:54:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: a.neundorf-work@gmx.net
Cc: linux1394-devel@lists.sourceforge.net

Hi Alex - Sorry I did not respond earlier. I was traveling...

Thanks for looking at the rawiso code.

> In ieee1394/ohci1394.c in ohci_recv_init() there is some code to set
> the block_irq_interval. The code doesn't do what the comment says or
> what one would think what it does on the first glance, basically it
> simply sets block_irq_interval to 1. The line marked with "+" would
> do what the comment says.

Correct. I had some problems with block_irq_interval > 1, so I chose
to hard-code it to 1 for now. Values higher than 1 caused DMA problems
that I never fully solved.

> I need to receive *all* packets of the sender, it sends pictures
> (it's a photocamera, no video). Now if the last dma packets don't
> generate interrupts (because they do not match the
> block_irq_interval) my user space app won't be notified about them.

That is correct. The OHCI card has two receive modes:
packet-per-buffer and buffer-fill. The only way to guarantee that you
receive every single packet is to choose packet-per-buffer mode and an
irq_interval of 1. (this is not currently the default, but it might be
a good idea to make it the default choice, for obvious reasons...)

> In order to work around this, I added a call
> raw1394_iso_recv_flush(), with the intent that it should send all
> already received blocks into userspace. Via a new ioctl() it simply
> calls ohci_iso_recv_bufferfill_task(); and it even seems to work :-)

That is a good solution. In addition to this new ioctl, I suggest that
you add code to _raw1394_iso_recv_packets() (in libraw1394/src/iso.c)
to use the RAW1394_ISO_STOP and RAW1394_ISO_STOP_NOSYNC return
values. The transmission code, _raw1394_iso_xmit_queue_packets(),
already does this, so you can just copy the code from there.

> Is there more stuff I have to take care of ?  I can send you the
> patch, but currently my "original" source are already some weeks
> old, so I have to update an "re-patch" first.

I would prefer a patch against the latest linux-2.4 branch. I will
test that, and if it works we can apply the same patch to the SVN
trunk.

> And now to my last problem: after the camera has sent the last iso
> packet, it does a write into my "firewire-memory", i.e. a memory
> area, which has been arm-mapped for writing by others. I get this
> event, everything is ok.  Actually I don't know whether this is
> actually related, but I never receive the last two iso packets. I
> expect 1091, and get only 1089. How can I debug this ?

Are you using packet-per-buffer mode? In order to receive every single
packet, you MUST pass irq_interval=1 to raw1394_iso_recv_init(). If
irq_interval is not equal to 1, then you will be using buffer-filll
mode, which makes it impossible to receive the very last packets (if
they are too small to trigger the interrupt).

In light of these issues, I suggest that we consider changing the
default value of irq_interval to 1. If the user passes a value of -1,
we should act as if he passed 1.

Regards,
Dan



