From: Hakan Ardo <hakan@debian.org>
Subject: Re: 1394b Fiber Optic
Message-ID: <20050715121943.GA26787@kalle.ardoe.net>
References: <20050713142931.GK32480@kalle.ardoe.net> <42D5B8DC.4080008@s5r6.in-berlin.de> <20050714101511.GO32480@kalle.ardoe.net> <42D6CCED.1060903@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <42D6CCED.1060903@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 15 05:22:36 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-user@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

Hi again,
I patched the ieee1394 driver to never use more than 400MBit/s, and now I
can access my camera! But I would realy want a better solution so maybe you
could point me to some specs of those "PHY port registers", and where in the
driver they should be red, and I'll have a try at ticking this problem of
your todo-list.

  Thanx!

On Thu, Jul 14, 2005 at 10:37:01PM +0200, Stefan Richter wrote:
> (linux1394-devel added to the recipients)
> 
> Hakan Ardo wrote:
> >On Thu, Jul 14, 2005 at 02:59:08AM +0200, Stefan Richter wrote:
> >>Hakan Ardo wrote:
> >>>I have a Prosilica PC1394B Fiber PCI card that is connected to a CV1280FC
> >>>camera with 50m fiber optics, that I can't get working with 2.6.12.
> >>
> >>What are the actual link and PHY speeds of the adapter and the camera?
> >
> >The adapter is based on a TSB82AA2 which can handle 800 MBit/s. The sales
> >people have led me to belewe that the camera can too, but I can't find
> >anything about it in any of the specs.
> [1.]
> >>AFAIR there are unresolved bugs in Linux WRT 1394b nodes with lower
> >>speeds.
> [2.]
> >>In addition, Linux does not work yet with devices whose link
> >>speed is lower than phy speed.
> >
> >OK, do you know where I can find those bug-repports?
> 
> [1.] http://marc.theaimsgroup.com/?t=107781458700006
> Manfred Weihs: "problem with 1394b nodes", 2004-02-26, linux1394-devel
> | I did some experiments with 1394b nodes offering one S200 and two S400
> | ports.
> | As demanded by 1394b these nodes report 3 as speed code (phy speed) in
> | their self id packets. According to 1394b this means: "Speed
> | capabilities reported in PHY port registers".
> 
> Linux does not read the PHY port registers yet to determine the PHY speed.
> Instead it assumes S800 capability of such nodes. The speed code which
> Manfred mentioned is taken from the same packets (self ID packets) as
> with 1394-1995 and 1394a devices but 1394b added further speed information
> in the port registers.
> 
> [.2] I don't know if there was ever a discussion about it, but this issue
> is even older. If Linux sends an asynchronous request to a node, the speed
> is not given by the sending software (application software or e.g. nodemgr
> kernel daemon) but rather determined from ieee1394's speed map. The
> allowable speeds in this map are computed from the PHY speeds of all nodes
> and do not take link speeds into account yet. Link speeds may be lower
> than phy speed.
> 
> (Both of these issues have been on my own todo list for several months now
> but I did not start to work on it yet...)
> 
> >OK, below is the logoutput with full debug when doing a busreset from
> >1394commander.  It seems like the communication is done at 800 MBit/s 
> >(spd=3)
> >and that the camera do respond in time but with ack=3, whete does this 
> >mean?
> >Ack=3 is reserved for future use in the OHCI v1.1 specs. I suppose it is
> >defined in v1.1+? Does anyone know where I can find it the v1.1+ specs?
> 
> I don't think there is anything official that is called OHCI 1.1+ even
> though some 1394b device vendors state that they are OHCI 1.1+ compliant.
> 
> There is an OHCI 1.2 draft but you can't rely on it either:
> http://ftp.se.kde.org/pub/vendor/microsoft/bussys/1394/OHCI/Draft_Specs/ohci1206.pdf
> 
> But you don't have to look that far. The debug printout from ohci1394 is
> not an ack code from IEEE 1394a table 6-13 but rather a packet event code
> from OHCI 1.1 table 3-2. 0x3 means evt_missing_ack = "A subaction gap was
> detected before an ack arrived or the received ack had a parity error."
> Perhaps the packet was indeed sent at a speed higher than the receiver's
> phy speed.
> 
> >The "unsolicited response packet" seems to originate from an later atempt 
> >to
> >write to node 63 at 100 MBit/s.
> 
> Packets to node 63 are broadcast packets. AFAIK nodes should never
> generate response subactions to broadcasts. Yet your log clearly shows
> that the unsolicited response came with the same tlabel as the broadcast
> packet.
> 
> I suspect now that this is a very common misbehaviour of many currently
> available FireWire devices. There are many sightings of a single
> "unsolicited response" after bus resets being reported here.
> 
> >BTW: ieee1394 debug says "send packet 100:" both when sending in 100 
> >MBit/s and 800
> >MBit/s, which could be fixed by extending the switch-construct at line 562
> >in ieee1394_code.c.
> 
> Yes, indeed. The debug macros in hpsb_send_packet() are bogus.
> -- 
> Stefan Richter
> -=====-=-=-= -=== -===-
> http://arcgraph.de/sr/
> 

-- 
Hakan Ardo



