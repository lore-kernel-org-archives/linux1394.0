Message-Id: <200210221944.g9MJilSE028717@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: 1394 on 32 bit architectures
In-Reply-To: <Pine.LNX.4.44.0210221437250.2021-100000@jeckle.adv>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 22 12:46:02 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: mxs@adv.sonybpe.com
Cc: linux1394-devel@lists.sourceforge.net

On 22 Oct, you wrote to linux1394-devel@lists.sourceforge.net:
> [...]
> saw the output from the proc fs showing the GUID of the node I just 
> inserted.  It only showed 0's in the top 32 bits.  This would appear to be 
> a problem with the formatted output code.

Two lines quoted from nodemgr.c:

		PUTF("Node[" NODE_BUS_FMT "]  GUID[%016Lx]:\n",
		     NODE_BUS_ARGS(ne->nodeid), (unsigned long long)ne->guid);

		PUTF("    Mask  : %016Lx\n", (unsigned long long)ne->tpool->pool);

I'm not sure about this, but the printf(3) man page I have here
tells that the "L" modifier is for floating point arguments,
while "l" and "ll" are for integer arguments. (L is not specified
by ANSI C, nor is long long.) Gcc 2.95.3/i386 does not warn about
this modifier, and a test reveals that it indeed takes it as a
long long modifier for integers --- but that does not necessarily
mean L is OK everywhere.

See if %016llx instead of %016Lx makes a difference for you.
-- 
Stefan Richter
-=====-=--=- =-=- =-==-
http://arcgraph.de/sr/




