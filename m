From: Ben Collins <bcollins@debian.org>
Subject: Re: eth1394 changes in SVN 954
Message-ID: <20030616164510.GX542@hopper.phunnypharm.org>
References: <1055736966.1878.39.camel@dell> <20030616133340.GR542@hopper.phunnypharm.org> <1055779995.9714.6072.camel@stevek> <20030616155046.GW542@hopper.phunnypharm.org> <1055785499.9714.6187.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1055785499.9714.6187.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 16 10:51:21 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Mon, Jun 16, 2003 at 10:44:55AM -0700, Steve Kinneberg wrote:
> On Mon, 2003-06-16 at 08:50, Ben Collins wrote:
> > On Mon, Jun 16, 2003 at 09:13:15AM -0700, Steve Kinneberg wrote:
> > > On Mon, 2003-06-16 at 06:33, Ben Collins wrote:
> > > > I removed the NET_IF_SG, and also removed skb_linearize(). This was
> > > > pointed out to me by David Miller, who certainly knows all there is to
> > > > know about the Linux ethernet and network subsystems.
> > > 
> > > OK, that definitely sounds like a better solution.  What about the
> > > NETIF_F_FRAGLIST flag?  Should that be removed as well?  Or does that
> > > just tell the IP stack that the network device may send a scatter-gather
> > > list for datagrams received off the wire?  (If that's the case, then the
> > > fragmentation reassembly should try to take advantage of that in the
> > > future.)
> > 
> > We may have to remove that aswell. Look at net/core/dev.c in
> > dev_queue_xmit(). If you still get problems, try getting rid of it.
> 
> Looks like it works with NETIF_F_FRAGLIST in place.  I'll put a comment
> by it suggesting that it might be the problem if anyone else reports
> data corruption along with some other fixes (notably the warning
> reported by Rand Dunlap).

Ok.

> As a side note, I seem to be having trouble connecting to the SVN
> server.  The SVN client just seems to hang as does viewcvs.

Fixed now.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



