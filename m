From: Ben Collins <bcollins@debian.org>
Subject: Re: SH4 and IEEE1394
Message-ID: <20030115152933.GP20933@hopper.phunnypharm.org>
References: <3E256733.44FB673B@emt.iis.fhg.de> <20030115151214.GN20933@hopper.phunnypharm.org> <3E257CB5.1B5B4100@emt.iis.fhg.de>
Mime-Version: 1.0
In-Reply-To: <3E257CB5.1B5B4100@emt.iis.fhg.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 15 07:59:28 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Joachim Deguara <dga@emt.iis.fhg.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Jan 15, 2003 at 04:22:29PM +0100, Joachim Deguara wrote:
> Ben Collins wrote:
> > 
> > On Wed, Jan 15, 2003 at 02:50:43PM +0100, Joachim Deguara wrote:
> > > Hello everyone,
> > >
> > >       I was just wondering if anyone out ther has had any experience and
> > > especially any success with using ieee1394 with the Hitachi SH4
> > > platform.   I am no kernel hacker but it seams like one needs to be
> > > quite knowledgeable to get it all working.  I would be interested to
> > > here how bad it was for others...
> > 
> > What ieee1394 chipset is the SH4 using? If it's OHCI, and it is
> > accessible via a PCI bus, then I suspect it may just work out of the
> > box.
> 
> That the beauty of the SH4 processor, it has a built in PCI bus so one
> can use it with any pci firewire card (and when you have the choice it
> seams the only logic decision is OHCI!).  Now the catch part of all of
> this is that the kernel, not exactly the module (well both), is somewhat
> specific for the SH4 processor.  What happened with me and where I am
> stuck is that when I compiled the ieee1394 modules and tried to insmod
> them it came back with
> 
> insmod: unresolved symbol __down_trylock
> 
> That symbol is something that, when compiled, ieee1394.o looks for, but
> the kernel does not have.  Well that is how I understand, of course
> there a chance that I am 100% wrong as I am no kernel hacker.

Were there any warnings during compilation? That is generally something
defined in the asm headers as a static inline.

What kernel version? Are you using latest linux1394 source?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



