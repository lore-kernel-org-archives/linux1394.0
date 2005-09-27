Subject: Re: rmmod ohci1394 hangs in OHCI_INIT_HAVE_TXRX_BUFFERS__MAYBE
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
In-Reply-To: <20050927082108.GA23998@suse.de>
References: <20050926154924.GA2389@suse.de> <20050927082108.GA23998@suse.de>
Message-Id: <1127812186.15882.129.camel@gaston>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 27 02:11:17 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 2005-09-27 at 10:21 +0200, Olaf Hering wrote:
>  On Mon, Sep 26, Olaf Hering wrote:
> 
> > 
> > I can not rmmod ohci1394 reliable on my powerbook pismo. It locks up the
> > machine. Adding some traces shows that it dies in the first
> > free_dma_rcv_ctx call in OHCI_INIT_HAVE_TXRX_BUFFERS__MAYBE in
> > ohci1394_pci_remove.
> > Sometimes I can rmmod twice, sometimes it happens right after the first
> > rmmod. I'm using nfsroot, 2.6.13 with a minimal config.
> > 
> > #!/bin/bash
> > mount -vt proc
> > /sbin/modprobe -v ohci1394
> > while /sbin/rmmod -v ohci1394 ; do /sbin/modprobe -v ohci1394 ; done
> 
> This appears to work ok on a pegasos and a G4, so it must be specific to
> the Pismo.
> Ben, any ideas?

Nope, no idea. Might not be specific to the pismo, but rather the pismo
exposing a latent bug, like DMA not properly stopped...

Ben.





