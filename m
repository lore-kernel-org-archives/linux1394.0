Subject: Re: eth1394 changes in SVN 954
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030616155046.GW542@hopper.phunnypharm.org>
References: <1055736966.1878.39.camel@dell>
	<20030616133340.GR542@hopper.phunnypharm.org>
	<1055779995.9714.6072.camel@stevek> 
	<20030616155046.GW542@hopper.phunnypharm.org>
Message-Id: <1055785499.9714.6187.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 16 10:46:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2003-06-16 at 08:50, Ben Collins wrote:
> On Mon, Jun 16, 2003 at 09:13:15AM -0700, Steve Kinneberg wrote:
> > On Mon, 2003-06-16 at 06:33, Ben Collins wrote:
> > > I removed the NET_IF_SG, and also removed skb_linearize(). This was
> > > pointed out to me by David Miller, who certainly knows all there is to
> > > know about the Linux ethernet and network subsystems.
> > 
> > OK, that definitely sounds like a better solution.  What about the
> > NETIF_F_FRAGLIST flag?  Should that be removed as well?  Or does that
> > just tell the IP stack that the network device may send a scatter-gather
> > list for datagrams received off the wire?  (If that's the case, then the
> > fragmentation reassembly should try to take advantage of that in the
> > future.)
> 
> We may have to remove that aswell. Look at net/core/dev.c in
> dev_queue_xmit(). If you still get problems, try getting rid of it.

Looks like it works with NETIF_F_FRAGLIST in place.  I'll put a comment
by it suggesting that it might be the problem if anyone else reports
data corruption along with some other fixes (notably the warning
reported by Rand Dunlap).

As a side note, I seem to be having trouble connecting to the SVN
server.  The SVN client just seems to hang as does viewcvs.
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




