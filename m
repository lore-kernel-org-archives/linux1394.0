Message-ID: <20030630191659.99313.qmail@web12008.mail.yahoo.com>
From: Bradley Klinkradt <b_klinkradt@yahoo.com>
Subject: Re: some notes on eth1394 testing
In-Reply-To: <20030630131152.GU501@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 30 12:17:15 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, "KR,RAMAPRASAD  (HP-India,ex2)" <ramaprasad.kr@hp.com>, "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

> sender_max_rec in the ARP is defined as the value of
> the sender's
> max_rec field in the bus info block. That has
> nothing to do with the
> MTU. On my system the max_rec is 4096, and my MTU is
> only 1500.
I disagree.  Should there not be a correlation between
these two value to effect the most efficient solution?
 Surely having to process to levels of fragmentation
due to a poorly chosen MTU is of concern?  I concede
that these values define when to fragment at different
points in the networking stack, but I feel that
thought should be given in the definiton of these
values

> 
> Of course, we should be using that value for when to
> fragment using
> rfc2734. However, that has nothing to do with
> Linux's IP fragmentation.
> If it did, we wouldn't need to do fragmentation on
> our own.

My comments come from the utilising of a proprietary
RFC 2734 implementation.  As far as I am aware this
solution was able to interoperate with XP at any valid
MTU.  This suggests to me that the error lies within
the eth1394 module.

But this is just my 2 cents worth

-Brad  



__________________________________
Do you Yahoo!?
SBC Yahoo! DSL - Now only $29.95 per month!
http://sbc.yahoo.com



