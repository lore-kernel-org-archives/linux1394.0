Message-ID: <44870A7A.8000205@joow.be>
Date: Wed, 07 Jun 2006 19:18:50 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: Edirol FA-101 and  Iso Xmit 0 Context died
References: <20060607165640.GA22226@skyvds.northernet.co.uk>
In-Reply-To: <20060607165640.GA22226@skyvds.northernet.co.uk>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: koniu@sheket.org
Cc: linux1394-devel@lists.sourceforge.net, Daniel Wagner <wagi@monom.org>

koniu@sheket.org wrote:

>Hello there,
>		
>I'm trying to get Edirol FA-101 [1] Firewire Audio Interface to work
>with
>my Thinkpad X31 [2] running Linux but I'm experiencing some very
>substantial 
>difficulties.
>
>
>
>[ SYNOPSIS ]
>
>ieee1394 subsys fails with:
>ohci1394: fw-host0: Unrecoverable error!
>ohci1394: fw-host0: Iso Xmit 0 Context died: ctrl[20649806] cmdptr[f000e2c3]
>ohci1394: fw-host0: IT DMA error - OHCI error code 0x04
>
>
>
>[ DESCRIPTION ]
>		
>Basically, I'm using libFreeBob [3] and SVN version of JACK [4] which
>now 
>includes FreeBob support. Everything compiles and starts fine but it's
>extremely unstable.
>
>When I run jackd with:
># jackd -R -v -dfreebob
>
>It continues to run until any general load emerges (top -d0 is enough)
>when it simply terminates. In dmesg I see:
>
>ohci1394: fw-host0: Unrecoverable error!
>ohci1394: fw-host0: Iso Xmit 0 Context died: ctrl[20649806]
>cmdptr[f000e2c3]
>ohci1394: fw-host0: IT DMA error - OHCI error code 0x04
>
>After that, I need to reload ieee1394 modules to be able to start jackd 
>again.
>
>
>
>[ ATTEMPTS ]
>
>Basing on info found in google I've tried the following:
>
>- loading ohci1394 with phys_dma=0 
>- forcing firewire to use an exclusive irq
>
>Also tested with kernels: 
>
>- 2.6.16 vanilla  
>- 2.6.16 vanilla + ieee1394 update patch [5]
>- 2.6.16-beyond [6]
>- 2.6.16.20 vanilla + ieee1394 update patch
>
>But nothing helped so far.
>
>
>
>[ ADDITIONAL INFO ]
>
>The system is a standard X31 laptop. The lspci output for firewire
>shows:
>
>02:00.2 FireWire (IEEE 1394): Ricoh Co Ltd R5C552 IEEE 1394 Controller
>  
>
I have heard that the Ricoh controller is very buggy and that it is 
almost unusable.

I would suggest to try a cardbus adapter and see if the problem persists.

Greets,

Pieter Palmers
FreeBob developer



