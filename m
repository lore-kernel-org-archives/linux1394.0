From: Ben Collins <bcollins@debian.org>
Subject: Re: some notes on eth1394 testing
Message-ID: <20030630182451.GY501@phunnypharm.org>
References: <20030630131152.GU501@phunnypharm.org> <20030630191659.99313.qmail@web12008.mail.yahoo.com>
Mime-Version: 1.0
In-Reply-To: <20030630191659.99313.qmail@web12008.mail.yahoo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 30 12:42:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bradley Klinkradt <b_klinkradt@yahoo.com>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, "KR,RAMAPRASAD  (HP-India,ex2)" <ramaprasad.kr@hp.com>, "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

On Mon, Jun 30, 2003 at 12:16:59PM -0700, Bradley Klinkradt wrote:
> > sender_max_rec in the ARP is defined as the value of
> > the sender's
> > max_rec field in the bus info block. That has
> > nothing to do with the
> > MTU. On my system the max_rec is 4096, and my MTU is
> > only 1500.
> I disagree.  Should there not be a correlation between
> these two value to effect the most efficient solution?
>  Surely having to process to levels of fragmentation
> due to a poorly chosen MTU is of concern?  I concede
> that these values define when to fragment at different
> points in the networking stack, but I feel that
> thought should be given in the definiton of these
> values

I think you misunderstand quite a few things.

There are already several levels of fragmentation handled in the
kernel's networking stack. You have the standard IP level fragmentation
that occurs due in part to MTU sizes limiting a packets' size. Then you
have scatter list situations (e.g. sendmsg).

Under the best circumstances, eth1394 should never have to decide on its
own that a packet needs to be fragmented. It should simply take the
fragments passed to it by the networking layer and send them on.

If everything is conveyed correctly to the kernel's IP stack, then the
only time the eth1394 driver should manually fragment is when a scatter
list is passed to it...it should never have to fragment on it's own.

> > 
> > Of course, we should be using that value for when to
> > fragment using
> > rfc2734. However, that has nothing to do with
> > Linux's IP fragmentation.
> > If it did, we wouldn't need to do fragmentation on
> > our own.
> 
> My comments come from the utilising of a proprietary
> RFC 2734 implementation.  As far as I am aware this
> solution was able to interoperate with XP at any valid
> MTU.  This suggests to me that the error lies within
> the eth1394 module.

Thanks for repeating what I have said twice now already.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



