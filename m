From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200908020410.n724Au6D013278@mercury.physics.adelaide.edu.au>
Subject: Re: nosy with PCILynx (not v2)
Date: Sun, 2 Aug 2009 13:40:56 +0930 (CST)
In-Reply-To: <tkrat.d4ffa00ceb1dd0ba@s5r6.in-berlin.de> from "Stefan Richter"
	at Aug 01, 2009 05:04:33 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Hi Stefan

> Olivier Cloirec wrote:
> > http://www.tomshardware.com/reviews/hercules-16,975.html
> 
> They write that it is bundled with a 13' (4m) long cable.  While this is
> still within the limits of the 1394 specification, it could make
> problems.  If you have the chance, also try with shorter cables.  You
> got missing responses, but more often you even got missing ACKs, which
> is a problem at the PHY level.

That's a thought.  Having said that, I've sucessfully snooped with 4m cables
on the bus with no problems at all.  Of course, some cables are better than
others - maybe one of the cables is marginal.  Given the other tests that
have been done though this seems unlikely.

> > When I'm running the same test with the following direct plugging:
> > Audio device ------- OHCI
> > It successes and give me informations belonging to my audio device
> > (see discover2.txt)
> 
> These logs show another, unrelated issue:  FFADO cannot increase the
> SPLIT TIMEOUT register of the local node.

What's this used for?  Is it something we ought to implement?  I'd be happy
to do so if you think it's important.  I'll take a look through the standard
and see if I can find out what it's meant to do.  If you happen to have the
reference handy feel free to drop me a line since it might be quicker than
crawling through the entire document. :-)

> furthermore audio streaming does not work with them yet.

That's due mainly to the lack of support for iso data transmission, isn't
it?  I think iso receive works (which is fine for camcorder capture, but
of course only allows data to be received from an audio device).

Regards
  jonathan



