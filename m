From: Ben Collins <bcollins@debian.org>
Subject: Re: 1394 on 32 bit architectures
Message-ID: <20021023143748.GR536@phunnypharm.org>
References: <Pine.LNX.4.44.0210221437250.2021-100000@jeckle.adv> <200210221944.g9MJilSE028717@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200210221944.g9MJilSE028717@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 23 07:39:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: mxs@adv.sonybpe.com, linux1394-devel@lists.sourceforge.net

On Tue, Oct 22, 2002 at 09:47:43PM +0200, Stefan Richter wrote:
> On 22 Oct, you wrote to linux1394-devel@lists.sourceforge.net:
> > [...]
> > saw the output from the proc fs showing the GUID of the node I just 
> > inserted.  It only showed 0's in the top 32 bits.  This would appear to be 
> > a problem with the formatted output code.
> 
> Two lines quoted from nodemgr.c:
> 
> 		PUTF("Node[" NODE_BUS_FMT "]  GUID[%016Lx]:\n",
> 		     NODE_BUS_ARGS(ne->nodeid), (unsigned long long)ne->guid);
> 
> 		PUTF("    Mask  : %016Lx\n", (unsigned long long)ne->tpool->pool);
> 
> I'm not sure about this, but the printf(3) man page I have here

printk != printf

Not to mention that the kernel does not support floating point integers.

Then there's this from linux/lib/vsprintf.c:

	if (qualifier == 'L')
		num = va_arg(args, long long);

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



