From: Ben Collins <bcollins@debian.org>
Subject: Re: rev 617 broken for kernel 2.4.19 + libraw access
Message-ID: <20021020015322.GA497@phunnypharm.org>
References: <200210200136.g9K1aCEu001666@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200210200136.g9K1aCEu001666@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 19 18:54:06 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Oct 20, 2002 at 03:39:06AM +0200, Stefan Richter wrote:
> I just compiled rev 617 drivers within a vanilla 2.4.19 kernel
> (with an insignificant modification to in nodemgr.c mentioned
> below).
> 
> The modules load fine as usual, but testlibraw and gscanbus come
> to a halt early. Testlibraw prints

I'm showing this aswell. What I can tell you is that sbp2 works fine for
me though. Please test with my r620 checkin (fixes the sem_getcount
problem), so you can see the tlable count per node please.

When I saw the problem, I had one tlabel out on my host node (node 00),
and yes, killing gscanbus locked my machine.

I would wager that this has happened in raw1394, and I wonder if it's
due to the Weihs merge, or with my tlabel work.

I'll track it down though.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



