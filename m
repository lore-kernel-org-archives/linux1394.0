Date: Thu, 9 Oct 2008 19:55:04 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [patch] prevent bus reset loops with 6-port hubs
In-Reply-To: <tkrat.756db155aa801593@s5r6.in-berlin.de>
Message-ID: <tkrat.607acf2b186673a8@s5r6.in-berlin.de>
References: <20081009141012.GA9241@redhat.com>
	<48EE1EDD.3050207@s5r6.in-berlin.de>
	<20081009154018.GA11834@redhat.com>
	<tkrat.756db155aa801593@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> I also don't find something explicit in the spec about this.

(Should have typed:  I too didn't find anything explicit in the spec on
this.)

[set local gap_count via PHY register write, after a bus reset]
>> I don't see any harm in setting it immediately afterward, especially if
>> it works.
> 
> See above:  1.) The gap count is supposed to be updated atomically
> across the whole bus, 2.) there "shall" be a bus reset right after a PHY
> config packet with T=1 was transmitted.

...and the reason for this applies to local gap count manipulation via
PHY register as well.  And 1394a page 127 says exactly this.

PS:  I wonder why the gap_count field in the PHY register is specified
as writable at all.
-- 
Stefan Richter
-=====-==--- =-=- -=--=
http://arcgraph.de/sr/




