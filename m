From: Ben Collins <bcollins@debian.org>
Subject: Re: some notes on eth1394 testing
Message-ID: <20030630184935.GZ501@phunnypharm.org>
References: <20030630131152.GU501@phunnypharm.org> <20030630191659.99313.qmail@web12008.mail.yahoo.com> <20030630182451.GY501@phunnypharm.org> <00ed01c33f41$7109aef0$ebc2aa84@fusion>
Mime-Version: 1.0
In-Reply-To: <00ed01c33f41$7109aef0$ebc2aa84@fusion>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 30 13:07:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Judd Tracy <jtracy@ist.ucf.edu>
Cc: Bradley Klinkradt <b_klinkradt@yahoo.com>, Steve Kinneberg <kinnebergsteve@acmsystems.com>, "KR,RAMAPRASAD  (HP-India,ex2)" <ramaprasad.kr@hp.com>, linux1394-devel@lists.sourceforge.net

> > If everything is conveyed correctly to the kernel's IP stack, then the
> > only time the eth1394 driver should manually fragment is when a scatter
> > list is passed to it...it should never have to fragment on it's own.
> 
> The rfc explicitly states that you have to fragment when the remote side has
> a smaller max_rec or if there is a node in between that can only handle
> slower traffic like S100.  Ideally the MTU should be set so that you can
> send the max size that the host hardware can send and then if the driver has
> to fragment after the IP layer so be it.  Realistically if you are running
> your networking over firewire you would optimize the bus topology so that
> you don't have slower devices in between nodes.
> 
> It really is a shame that we have to deal with both IP layer fragmentation
> and firewire level.

There's the problem. max_rec != MTU. If the XP box has a max_rec of 2048
and an MTU of 1500, we will see 2048, but sending a 2048 byte packet
supposedly makes XP ignore us.

> BTW is there still a reason why the driver is called eth1394.  Should it not
> be called ip1394 as I don't believe it works with raw ethernet packets.

Legacy. Maybe we'll rename it soon. Before it was called eth1394 because
it basically wrapped normal ethernet packets in 1394 packets.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



