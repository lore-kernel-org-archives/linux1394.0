Message-ID: <490635E6.2020901@s5r6.in-berlin.de>
Date: Mon, 27 Oct 2008 22:43:02 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] prevent bus reset loops with 6-port hubs
References: <20081009141012.GA9241@redhat.com>
	<48EE1EDD.3050207@s5r6.in-berlin.de>
	<20081009154018.GA11834@redhat.com>
	<tkrat.756db155aa801593@s5r6.in-berlin.de>
	<20081010202446.GA3316@redhat.com>
	<48EFCC5B.6000204@s5r6.in-berlin.de>
In-Reply-To: <48EFCC5B.6000204@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

> Jay Fenlason wrote:
[set the local node's gap count field in its PHY register _after_ the
corresponding bus reset]

I think I should summarize my POV on this issue:

  - The problematic behavior is seen on Jay's VT6306 but not on mine.
    VT6306 is basically a 1394a controller, but Jay's chip revision
    obviously doesn't adhere to the rules regarding gap count updates
    vs. bus resets in 1394a, at least in presence of a 6-port hub and
    maybe certain other PHYs.

  - We have no way to detect a broken PHY, except for watching what gap
    counts come in.  (Too unreliable, gap count deviations like this
    can also have other reasons.)

  - Setting the gap count after bus reset on /correctly/ behaving PHYs
    disrupts arbitration when one or more other nodes join the bus,
    at least temporarily.  All sorts of weirdness WRT subsequent node
    discovery and bus management may result.  I don't like that.

If we fix the bus manager code to fall back to gap count 63 if it
detects that lowering the gap count on all nodes alike doesn't work ---
like it should do anyway as per the spec --- this issue with some
combinations of certain VT6306 revisions and the known quirky TSB41LV06A
would be fixed as well, although those buggy buses would then run with a
suboptimal gap count.

Am I right, or am I right?
-- 
Stefan Richter
-=====-==--- =-=- ==-==
http://arcgraph.de/sr/



