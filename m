Subject: Re: eth1394 changes in SVN 954
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030616133340.GR542@hopper.phunnypharm.org>
References: <1055736966.1878.39.camel@dell> 
	<20030616133340.GR542@hopper.phunnypharm.org>
Message-Id: <1055779995.9714.6072.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 16 09:14:15 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Steve Kinneberg <kberg@pobox.com>, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2003-06-16 at 06:33, Ben Collins wrote:
> On Sun, Jun 15, 2003 at 09:16:06PM -0700, Steve Kinneberg wrote:
> > I'll probably put the skb_linearize() back in until a better solution
> > presents itself (this time with a comment as to its existence in the
> > code).
> 
> No, don't. The reason you had to call skb_linearize() was because
> NET_IF_SG was put in the ethernet flags...SG meaning scatter-gather.
> Removing that flag means skb_linearize() doesn't have to be called.
> 
> I removed the NET_IF_SG, and also removed skb_linearize(). This was
> pointed out to me by David Miller, who certainly knows all there is to
> know about the Linux ethernet and network subsystems.

OK, that definitely sounds like a better solution.  What about the
NETIF_F_FRAGLIST flag?  Should that be removed as well?  Or does that
just tell the IP stack that the network device may send a scatter-gather
list for datagrams received off the wire?  (If that's the case, then the
fragmentation reassembly should try to take advantage of that in the
future.)

Thanks,
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




