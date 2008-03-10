Date: Mon, 10 Mar 2008 15:46:55 +0100
From: Philippe De Muyter <phdm@localhost>
Subject: Re: optic fiber repeaters support status
Message-ID: <20080310144654.GA11316@netgate.macqel>
References: <20080309220225.GA3411@netgate.macqel>
	<47D460BB.8050705@php-site.de>
	<20080309221944.GA3863@netgate.macqel>
	<47D466A5.9000804@s5r6.in-berlin.de>
	<20080310111133.GA8401@netgate.macqel>
	<20080310113241.GA9998@netgate.macqel>
	<20080310115231.GA10136@netgate.macqel>
	<1205156284.6030.63.camel@spiff>
MIME-Version: 1.0
In-Reply-To: <1205156284.6030.63.camel@spiff>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <ddouxcha@is.naist.jp>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

On Mon, Mar 10, 2008 at 10:38:04PM +0900, Damien Douxchamps wrote:
> Hello Philippe,
> 
> On Mon, 2008-03-10 at 12:52 +0100, Philippe De Muyter wrote:
> > Hi Stephan and Matthias,
> > 
> > On Mon, Mar 10, 2008 at 12:32:41PM +0100, I wrote:
> > [...]
> > > 01:04.0 FireWire (IEEE 1394): Agere Systems FW323 (rev 61)
> > > 
> > > I will try with a different one and let you know.
> > 
> > I now tried with another linux box (not the one where it should work :))
> > whose motherboard has a
> > 08:03.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host Controller (rev c0)
> > 
> > and coriander works perfectly at 400 Mbps through the two GOF repeaters.
> 
> Do you use the same version of libdc1394/coriander on both boxes? The
> way devices are probed on the bus changed in libdc1394 2.0.x and can
> lead to 3 sec hangs with some cameras. It is not impossible that the hub
> is triggering a similar issue.

Yes, and furthermore I have also tested with another FW323-based board
as second ieee394 board in the VIA-equipped motherboard, with the same
bad results : coriander or gscanbus just halt before opening their
first window.

On the other computer originally equipped with a FW323, I then have tested
with a NEC1394P3 REV A board with a D72874GC chip, and coriander can receive
using the GOF repeaters 30 fps of 1024x768 8-bit greyscale pictures at
S400 without any problem.

It seems like the culprit is the FW323 chip. 

Summary : the FW323/GOF repeater 800 combination is not supported anymore
at the moment (2.6.22) in linux.  IIRC it used to work with linux 2.4.21.

Philippe



