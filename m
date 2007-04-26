Date: Thu, 26 Apr 2007 18:36:54 +0200
From: Philippe De Muyter <phdm@localhost>
Subject: Re: agere chip and repeater (Re: regression in repeater support)
Message-ID: <20070426163654.GB32357@ingate.macqel.be>
References: <20070424140906.GA23134@ingate.macqel.be>
	<20070425084130.GA18188@ingate.macqel.be>
	<20070425110911.GA23294@ingate.macqel.be>
	<20070425141928.GA28493@ingate.macqel.be>
	<1177595942.4860.2.camel@PISCES.MIT.EDU>
Mime-Version: 1.0
In-Reply-To: <1177595942.4860.2.camel@PISCES.MIT.EDU>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

Hi David and Stephan,

I have retested using testlibraw, and here is the result :

Without repeater :
	$ ./testlibraw
	successfully got handle
	current generation number: 1
	1 card(s) found
	  nodes on bus:  2, card name: ohci1394
	using first card found: 2 nodes on bus, local ID is 1, IRM is 1

	doing transactions with custom tag handler
	trying to send read request to node 0... completed with value 0xf2b728a1
	trying to send read request to node 1... completed with value 0x3ac028a1

	using standard tag handler and synchronous calls
	trying to read from node 0... completed with value 0xe3c528a1
	trying to read from node 1... completed with value 0xefc928a1

	testing FCP monitoring on local node
	got fcp command from node 1 of 8 bytes: 01 23 45 67 89 ab cd ef
	got fcp response from node 1 of 8 bytes: 01 23 45 67 89 ab cd ef
	testing config rom stuff
	get_config_rom returned 0, romsize 64, rom_version 3
	here are the first 10 quadlets:
	0. quadlet: 0x5e6e0404
	1. quadlet: 0x34393331
	2. quadlet: 0x32a264e0
	3. quadlet: 0x0205bd30
	4. quadlet: 0x680c0000
	5. quadlet: 0xe46a0300
	6. quadlet: 0x05bd3003
	7. quadlet: 0x02000081
	8. quadlet: 0xc083000c
	9. quadlet: 0x2a2c0600
	update_config_rom returned 0

	polling for leftover messages
	$

With repeaters :
	$ ./testlibraw
	successfully got handle
	current generation number: 1
	1 card(s) found
	  nodes on bus:  4, card name: ohci1394
	using first card found: 4 nodes on bus, local ID is 1, IRM is 1

	doing transactions with custom tag handler
	trying to send read request to node 0...

Output stops here, and the program is unkillable (^C or kill -9)

I see no message in `dmesg'

Philippe

On Thu, Apr 26, 2007 at 09:59:02AM -0400, David Moore wrote:
> A while back, I recall there were some memory corruption bugs in
> libdc1394's topology scanning.  Since this repeater may tickle some
> generally unused code in topology scanning, I suggest trying to simplify
> your test code to use only libraw1394 and not libdc1394.  This would
> help isolate the problem.
> 
> -David
> 
> On Wed, 2007-04-25 at 16:19 +0200, Philippe De Muyter wrote:
> > Hi all,
> > 
> > My problem is not fixed, but the cause is not the driver's version, but the
> > chip on the ieee1394 board :)
> > 
> > My 10.2 machine was equipped with a Belkin baord with an Agere chip :
> > 	Agere Systems FW323 (rev 61)
> > this board does not work with my repeater.
> > 
> > With other boards, e.g.
> > 	VIA Technologies, Inc. IEEE 1394 Host Controller (rev 46),
> > 	Texas Instruments TSB12LV26 IEEE-1394 Controller (Link),
> > 	and another baord with a NEC chip
> > everything is fine.
> > 
> > The following is still abnormal : with the Belkin chip with a repeater,
> > the processes trying to work with ieee1394 devices are blocked and unkillable.
> > 
> > Philippe
> > 
> > On Wed, Apr 25, 2007 at 01:09:11PM +0200, Philippe De Muyter wrote:
> > > Hi all,
> > > 
> > > I must add that it is already broken with OpenSuse 10.2 (linux-2.6.18.2-34),
> > > but worked with Suse 9.0 (linux-2.4.21, the old 2.4 kernel I mentioned below)
> > > 
> > > Philippe
> > > 
> > > On Wed, Apr 25, 2007 at 10:41:30AM +0200, Philippe De Muyter wrote:
> > > > I must add that I now also tested with an old 2.4 kernel, and coriander
> > > > works with that.  So this is really a regression, hence the new subject.
> > > > 
> > > > Any suggestion ?
> > > > 
> > > > Philippe
> > > > 
> > > > I wrote:
> > > > > Hi all,
> > > > > 
> > > > > I try to use a `Glass Optical Fiber Repeater 800' from Unibrain between
> > > > > my ptgrey camera and my linux computer.  Without the repeater, everything
> > > > > works fine, but with it the programs don't ever start !
> > > > > 
> > > > > I try e.g. coriander, or dc1394_reset_bus, but they both get blocked, and
> > > > > are not killable.  They die however if I unplug the firewire cable from the
> > > > > computer port.
> > > > > 
> > > > > When they are blocked, `ps' shows `raw1394_read' as WCHAN.
> > > > > 
> > > > > This is with the latest (svn/cvs) versions of the ieee1394 drivers,
> > > > > libraw1394, libdc1394 and coriander.
> > > > > 
> > > > > The hardware works, as a colleague of mine has shown with ptgrey's flycap
> > > > > running on ms-windows :(
> > > > > 
> > > > > Any suggestion ?
> > > > > 
> > > > > Philippe
> > > > -- 
> > > > Philippe De Muyter  phdm at macqel dot be  Tel +32 27029044
> > > > Macq Electronique SA  rue de l'Aeronef 2  B-1140 Bruxelles  Fax +32 27029077
> > > > 
> > > > -------------------------------------------------------------------------
> > > > This SF.net email is sponsored by DB2 Express
> > > > Download DB2 Express C - the FREE version of DB2 express and take
> > > > control of your XML. No limits. Just data. Click to get it now.
> > > > http://sourceforge.net/powerbar/db2/
> > > > _______________________________________________
> > > > mailing list linux1394-devel@lists.sourceforge.net
> > > > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> > > 
> > > -- 
> > > Philippe De Muyter  phdm at macqel dot be  Tel +32 27029044
> > > Macq Electronique SA  rue de l'Aeronef 2  B-1140 Bruxelles  Fax +32 27029077
> > > 
> > > -------------------------------------------------------------------------
> > > This SF.net email is sponsored by DB2 Express
> > > Download DB2 Express C - the FREE version of DB2 express and take
> > > control of your XML. No limits. Just data. Click to get it now.
> > > http://sourceforge.net/powerbar/db2/
> > > _______________________________________________
> > > mailing list linux1394-devel@lists.sourceforge.net
> > > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> > 

-- 
Philippe De Muyter  phdm at macqel dot be  Tel +32 27029044
Macq Electronique SA  rue de l'Aeronef 2  B-1140 Bruxelles  Fax +32 27029077



