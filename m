Date: Sat, 1 Aug 2009 17:04:33 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: nosy with PCILynx (not v2)
In-Reply-To: <1247245275.3424381249135655265.JavaMail.root@zimbra1-e1.priv.proxad.net>
Message-ID: <tkrat.d4ffa00ceb1dd0ba@s5r6.in-berlin.de>
References: <127942918.3423621249135127579.JavaMail.root@zimbra1-e1.priv.proxad.net>
	<1247245275.3424381249135655265.JavaMail.root@zimbra1-e1.priv.proxad.net>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olivier Cloirec <olivier.cloirec@free.fr>
Cc: linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Olivier Cloirec wrote:
> http://www.tomshardware.com/reviews/hercules-16,975.html

They write that it is bundled with a 13' (4m) long cable.  While this is
still within the limits of the 1394 specification, it could make
problems.  If you have the chance, also try with shorter cables.  You
got missing responses, but more often you even got missing ACKs, which
is a problem at the PHY level.

> 4) the topography is the same as you suggested i.e.
> Audio device ------- PCILynx ------- Other PC
> 
> I also tried basic test on ffado with a PCI OHCI card on the same PC
> where PCILynx is installed:
> Audio device ------- PCILynx ------- OHCI
> When I run ffado-svn/libffado/tests/ffado-test Discover (for looking
> at a device) I get no info (see attached discover.txt).

And how do PCILynx -- audio device -- PC, or audio device -- PC --
PCILynx work, respectively?

> When I'm running the same test with the following direct plugging:
> Audio device ------- OHCI
> It successes and give me informations belonging to my audio device
> (see discover2.txt)

These logs show another, unrelated issue:  FFADO cannot increase the
SPLIT TIMEOUT register of the local node.  Are you running the newer
firewire-core and firewire-ohci drivers instead of raw1394 + ieee1394 +
ohci1394?  For the time being, you need the latter ones because the new
drivers are not yet interoperable with FFADO.  Among else, the new
drivers do not implement SPLIT TIMEOUT yet; furthermore audio streaming
does not work with them yet.
-- 
Stefan Richter
-=====-==--= =--- ----=
http://arcgraph.de/sr/




