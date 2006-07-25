From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200607250005.k6P05gow004994@auster.physics.adelaide.edu.au>
Subject: Re: Raw1394 1394b 800Mbit/s Speed limitation?
Date: Tue, 25 Jul 2006 09:35:42 +0930 (CST)
In-Reply-To: <mailman.55.1153767929.3139.linux1394-devel@lists.sourceforge.net>
	from "linux1394-devel-request@lists.sourceforge.net" at Jul 24,
	2006 12:05:29 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: stefanr@s5r6.in-berlin.de, Jonathan Woithe <jwoithe@localhost>

> BTW, some people reported that IT has been broken since Linux 2.6.13.
> Linux 2.6.12 was the last kernel that worked for them. Nobody hunted
> this bug down yet.

FYI Iso transmit seems to work fine for me under 2.6.16 and 2.6.17, and I
*think* it's been ok even earlier than that.  I use it regularly as part of
driver development for a firewire audio interface I'm working on in
collaboration with the freebob guys.  However, one thing I did notice very
early on was that iso transmit was unreliable when using libraw1394 1.2.0.
Upgrading to version 1.2.1 fixed this for me.

Regards
  jonathan



