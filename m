Message-ID: <3E257CB5.1B5B4100@emt.iis.fhg.de>
From: Joachim Deguara <dga@emt.iis.fhg.de>
MIME-Version: 1.0
Subject: Re: SH4 and IEEE1394
References: <3E256733.44FB673B@emt.iis.fhg.de> <20030115151214.GN20933@hopper.phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 15 08:41:51 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Ben Collins wrote:
> 
> On Wed, Jan 15, 2003 at 02:50:43PM +0100, Joachim Deguara wrote:
> > Hello everyone,
> >
> >       I was just wondering if anyone out ther has had any experience and
> > especially any success with using ieee1394 with the Hitachi SH4
> > platform.   I am no kernel hacker but it seams like one needs to be
> > quite knowledgeable to get it all working.  I would be interested to
> > here how bad it was for others...
> 
> What ieee1394 chipset is the SH4 using? If it's OHCI, and it is
> accessible via a PCI bus, then I suspect it may just work out of the
> box.

That the beauty of the SH4 processor, it has a built in PCI bus so one
can use it with any pci firewire card (and when you have the choice it
seams the only logic decision is OHCI!).  Now the catch part of all of
this is that the kernel, not exactly the module (well both), is somewhat
specific for the SH4 processor.  What happened with me and where I am
stuck is that when I compiled the ieee1394 modules and tried to insmod
them it came back with

insmod: unresolved symbol __down_trylock

That symbol is something that, when compiled, ieee1394.o looks for, but
the kernel does not have.  Well that is how I understand, of course
there a chance that I am 100% wrong as I am no kernel hacker.

-joachim

> 
> --
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> Deqo       - http://www.deqo.com/

-- 
Joachim Deguara				Email: dga@emt.iis.fhg.de
Fraunhofer IIS-AEMT			Phone: +49 3677/669-4022 
Helmholzring 1, 98693 Ilmenau, Germany	Fax:   +49 3677/669-4024



