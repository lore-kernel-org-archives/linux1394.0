Message-ID: <00ed01c33f41$7109aef0$ebc2aa84@fusion>
From: "Judd Tracy" <jtracy@ist.ucf.edu>
References: <20030630131152.GU501@phunnypharm.org> <20030630191659.99313.qmail@web12008.mail.yahoo.com> <20030630182451.GY501@phunnypharm.org>
Subject: Re: some notes on eth1394 testing
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 30 12:56:06 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>, Bradley Klinkradt <b_klinkradt@yahoo.com>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, "KR,RAMAPRASAD  (HP-India,ex2)" <ramaprasad.kr@hp.com>, linux1394-devel@lists.sourceforge.net

----- Original Message ----- 
From: "Ben Collins" <bcollins@debian.org>
To: "Bradley Klinkradt" <b_klinkradt@yahoo.com>
Cc: "Steve Kinneberg" <kinnebergsteve@acmsystems.com>; "KR,RAMAPRASAD
(HP-India,ex2)" <ramaprasad.kr@hp.com>;
<linux1394-devel@lists.sourceforge.net>
Sent: Monday, June 30, 2003 2:24 PM
Subject: Re: some notes on eth1394 testing


> On Mon, Jun 30, 2003 at 12:16:59PM -0700, Bradley Klinkradt wrote:
> > > sender_max_rec in the ARP is defined as the value of
> > > the sender's
> > > max_rec field in the bus info block. That has
> > > nothing to do with the
> > > MTU. On my system the max_rec is 4096, and my MTU is
> > > only 1500.
> > I disagree.  Should there not be a correlation between
> > these two value to effect the most efficient solution?
> >  Surely having to process to levels of fragmentation
> > due to a poorly chosen MTU is of concern?  I concede
> > that these values define when to fragment at different
> > points in the networking stack, but I feel that
> > thought should be given in the definiton of these
> > values
>
> I think you misunderstand quite a few things.
>
> There are already several levels of fragmentation handled in the
> kernel's networking stack. You have the standard IP level fragmentation
> that occurs due in part to MTU sizes limiting a packets' size. Then you
> have scatter list situations (e.g. sendmsg).
>
> Under the best circumstances, eth1394 should never have to decide on its
> own that a packet needs to be fragmented. It should simply take the
> fragments passed to it by the networking layer and send them on.
>
> If everything is conveyed correctly to the kernel's IP stack, then the
> only time the eth1394 driver should manually fragment is when a scatter
> list is passed to it...it should never have to fragment on it's own.

The rfc explicitly states that you have to fragment when the remote side has
a smaller max_rec or if there is a node in between that can only handle
slower traffic like S100.  Ideally the MTU should be set so that you can
send the max size that the host hardware can send and then if the driver has
to fragment after the IP layer so be it.  Realistically if you are running
your networking over firewire you would optimize the bus topology so that
you don't have slower devices in between nodes.

It really is a shame that we have to deal with both IP layer fragmentation
and firewire level.

BTW is there still a reason why the driver is called eth1394.  Should it not
be called ip1394 as I don't believe it works with raw ethernet packets.

Judd Tracy





