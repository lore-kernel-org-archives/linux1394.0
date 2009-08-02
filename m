From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200908020405.n7245UwC013267@mercury.physics.adelaide.edu.au>
Subject: Re: nosy with PCILynx (not v2)
Date: Sun, 2 Aug 2009 13:35:30 +0930 (CST)
In-Reply-To: <1247245275.3424381249135655265.JavaMail.root@zimbra1-e1.priv.proxad.net>
	from "Olivier Cloirec" at Aug 01, 2009 04:07:35 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olivier Cloirec <olivier.cloirec@free.fr>
Cc: linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Hi Olivier

> Thanks for your answer and sorry for the lack of informations, it has been
> a long since I post to a list!

That's fine, no problem.

> Actually, I want to scan the device protocol (async) and develop a driver
> based on FFADO. I'm working with last SVN tree version of FFADO.

Although this has no bearing on the present problem, make sure you're using
svn trunk.  The 2.0 branch would not be appropriate for the development of a
new driver.

> 1) the device is an Hercules 16/12 FW with vendorid = 0x000008D3, 
> modelid = 0x00010001 ...

Ok.

> 2) I'm running a 2.6.26-gentoo-r2 kernel. ...
> 3) I'm running the last nosy git tree version as found on 
> http://cgit.freedesktop.org/~krh/nosy/tree/

Good, that should all be ok.

> I also tried basic test on ffado with a PCI OHCI card on the same PC where
> PCILynx is installed:
> Audio device ------- PCILynx ------- OHCI
> When I run ffado-svn/libffado/tests/ffado-test Discover (for looking at a
> device) I get no info (see attached discover.txt).

I agree that in these circumstances it seems very much like the PCILynx card
is stopping the packets getting through.  I can't imagine why this might be
though - it's certainly not something I've encountered in the past.  Here's
an oddball idea: could you try the tests again but have the PCILynx PC
turned off?  Still have the PCILynx card in the middle of the bus, however. 
In theory this should still allow the bus to function - at least it does
with my PCILynx2 card.  Although a failure in this test won't prove
anything, if it *does* happen to work I'd start to become a little
suspicious of the PCILynx card hardware.

Here's another test you could do.  Leave things connected as before, fire up
the PCILynx PC but *don't* load the nosy module.  Again, the bus should
still work.  If it doesn't then nosy can't be implicated in the failure
because it's not loaded.

If the card is second-hand, it might be a good idea to have a good look at
the solder joints where the external sockets connect to the circuit board. 
There's a not insignificant chance that something has "dry jointed" and
needs a touch-up.

> Also, when I use this topography:
> Audio device ------- OHCI ------- Other PC
> I'm able to use the sound device with "Other PC" as if it were "Audio
> device ------- Other PC" and I'm also able to capture ISO streaming
> packets with dumpiso

Yes, that all makes sense.  The iso packets are easy to see.  Unfortunately,
they're not the most interesting part of the process.  Sure, they let you
see audio from the device, but to actually control the device and get
streaming operational in the first place you need the async packets.

> I got the following sheets ... In the second one, there is a Changelog (p.
> 135). To my mind, snooping mode is OK with TSB12LV21A. The only
> significant difference is the FIFO size.

AFAIK nosy was originally written against the original PCILynx card. 
Therefore it should "just work".

> I prefer Cc the list unless you got a better place (list/forum?) to talk
> about (may be it would be useful for someone else.

The ffado-devel list is possibly more appropriate, but we can stick here for
now if you like.

Regards
  jonathan



