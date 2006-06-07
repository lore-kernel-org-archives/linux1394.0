Date: Wed, 7 Jun 2006 18:34:42 +0100
Subject: Re: Edirol FA-101 and  Iso Xmit 0 Context died
Message-ID: <20060607173442.GA14534@skyvds.northernet.co.uk>
References: <20060607165640.GA22226@skyvds.northernet.co.uk>
	<44870A7A.8000205@joow.be>
Mime-Version: 1.0
In-Reply-To: <44870A7A.8000205@joow.be>
From: Grzegorz Kusnierz <koniu@skyvds.northernet.co.uk>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net, Daniel Wagner <wagi@monom.org>

> >ohci1394: fw-host0: Iso Xmit 0 Context died: ctrl[20649806] 
> >cmdptr[f000e2c3]
> >ohci1394: fw-host0: IT DMA error - OHCI error code 0x04
> >
> >
> >
> >[ DESCRIPTION ]
> >		
> >Basically, I'm using libFreeBob [3] and SVN version of JACK [4] which
> >now 
> >includes FreeBob support. Everything compiles and starts fine but it's
> >extremely unstable.
> >
> >When I run jackd with:
> ># jackd -R -v -dfreebob
> >
> >It continues to run until any general load emerges (top -d0 is enough)
> >when it simply terminates. In dmesg I see:
> >
> >ohci1394: fw-host0: Unrecoverable error!
> >ohci1394: fw-host0: Iso Xmit 0 Context died: ctrl[20649806]
> >cmdptr[f000e2c3]
> >ohci1394: fw-host0: IT DMA error - OHCI error code 0x04
> >
> >After that, I need to reload ieee1394 modules to be able to start jackd 
> >again.
> >
> >
> >
> >[ ATTEMPTS ]
> >
> >Basing on info found in google I've tried the following:
> >
> >- loading ohci1394 with phys_dma=0 
> >- forcing firewire to use an exclusive irq
> >
> >Also tested with kernels: 
> >
> >- 2.6.16 vanilla  
> >- 2.6.16 vanilla + ieee1394 update patch [5]
> >- 2.6.16-beyond [6]
> >- 2.6.16.20 vanilla + ieee1394 update patch
> >
> >But nothing helped so far.
> >
> >
> >
> >[ ADDITIONAL INFO ]
> >
> >The system is a standard X31 laptop. The lspci output for firewire
> >shows:
On 6/7/06, Pieter Palmers <pieterp@joow.be> wrote:

> >02:00.2 FireWire (IEEE 1394): Ricoh Co Ltd R5C552 IEEE 1394
> >Controller
> I have heard that the Ricoh controller is very buggy and that it is
> almost unusable.

Darn, how's that possible? Anyway, would you be able to recommend some
cards/chips that are known to work fine with Linux? 

Also, would a card like that offer decent performance? I'm quite
unfamiliar with cardbus actually - should I expect some problems with
that as well. I doesn't look so very good when I think about it now:

02:00.0 CardBus bridge: Ricoh Co Ltd RL5c476 II (rev aa)
02:00.1 CardBus bridge: Ricoh Co Ltd RL5c476 II (rev aa)

(but I guess these fall under not-this-list already)

thanks a lot for the tip, i'll see what i can dig out

cheers,
koniu

ps. btw, it's great to see freebob and its devs active - it's something
i'll be relying on a lot now, so... keep up the good job (=



