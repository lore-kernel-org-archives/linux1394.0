From: Ben Collins <bcollins@debian.org>
Subject: Re: eth1394 changes in SVN 954
Message-ID: <20030616155046.GW542@hopper.phunnypharm.org>
References: <1055736966.1878.39.camel@dell> <20030616133340.GR542@hopper.phunnypharm.org> <1055779995.9714.6072.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1055779995.9714.6072.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 16 09:57:18 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Mon, Jun 16, 2003 at 09:13:15AM -0700, Steve Kinneberg wrote:
> On Mon, 2003-06-16 at 06:33, Ben Collins wrote:
> > On Sun, Jun 15, 2003 at 09:16:06PM -0700, Steve Kinneberg wrote:
> > > I'll probably put the skb_linearize() back in until a better solution
> > > presents itself (this time with a comment as to its existence in the
> > > code).
> > 
> > No, don't. The reason you had to call skb_linearize() was because
> > NET_IF_SG was put in the ethernet flags...SG meaning scatter-gather.
> > Removing that flag means skb_linearize() doesn't have to be called.
> > 
> > I removed the NET_IF_SG, and also removed skb_linearize(). This was
> > pointed out to me by David Miller, who certainly knows all there is to
> > know about the Linux ethernet and network subsystems.
> 
> OK, that definitely sounds like a better solution.  What about the
> NETIF_F_FRAGLIST flag?  Should that be removed as well?  Or does that
> just tell the IP stack that the network device may send a scatter-gather
> list for datagrams received off the wire?  (If that's the case, then the
> fragmentation reassembly should try to take advantage of that in the
> future.)

We may have to remove that aswell. Look at net/core/dev.c in
dev_queue_xmit(). If you still get problems, try getting rid of it.

Oh, and yes, supporting a frag list would make things nice. I haven't
looked at your frag handling code, but you should be able to create and
store an sk_buff for each fragement, and link them via the frag_list.
net/core/skbuff.c will probably give you some pointers on how to do
this. It should reduce the amount of copying you are having to do.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



