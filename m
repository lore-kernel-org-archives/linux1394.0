Subject: Re: some notes on eth1394 testing
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <00ff01c33f43$90e3c1f0$ebc2aa84@fusion>
References: <20030630131152.GU501@phunnypharm.org>
	<20030630191659.99313.qmail@web12008.mail.yahoo.com>
	<20030630182451.GY501@phunnypharm.org>
	<00ed01c33f41$7109aef0$ebc2aa84@fusion>
	<20030630184935.GZ501@phunnypharm.org> 
	<00ff01c33f43$90e3c1f0$ebc2aa84@fusion>
Message-Id: <1057007704.6044.7997.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 30 14:16:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Judd Tracy <jtracy@ist.ucf.edu>
Cc: Ben Collins <bcollins@debian.org>, Bradley Klinkradt <b_klinkradt@yahoo.com>, "KR,RAMAPRASAD    (HP-India,ex2)" <ramaprasad.kr@hp.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Mon, 2003-06-30 at 13:09, Judd Tracy wrote:
> >
> > There's the problem. max_rec != MTU. If the XP box has a max_rec of 2048
> > and an MTU of 1500, we will see 2048, but sending a 2048 byte packet
> > supposedly makes XP ignore us.
> 
> That is great if we are talking to just one computer but what if you are
> talking to multiples?  Do we just change the MTU to the smallest value of
> max_rec for all of the machine.  I don't think that is a very good choice as

No, the link fragmentation will take care of nodes that cannot handle
1500 byte packets.  It's kind of hidden in the RFC (I indicated where
and Ben even quoted part of it to the list earlier in this thread), but
it does say, in a less than direct way, that the default MTU is either
1500 or less depending on limitations of the node.  In other words,
nodes with a max_rec of 2048 or 4096 would still use a default MTU of
1500.  There should be nothing stopping you from doing "ifconfig eth1
mtu 2032"

> it punishes all of the other hosts with higher max_rec(s).  That is why
> there is a section in the rfc to deal with this and fragment packets sent to
> less capable machines.  I am just afraid that M$ did not completely follow
> the rfc.

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




