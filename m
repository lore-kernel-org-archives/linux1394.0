Message-ID: <20030630134919.47890.qmail@web12006.mail.yahoo.com>
From: Bradley Klinkradt <b_klinkradt@yahoo.com>
Subject: Re: some notes on eth1394 testing
In-Reply-To: <20030628144831.GE501@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 30 06:50:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>, Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: "KR,RAMAPRASAD  (HP-India,ex2)" <ramaprasad.kr@hp.com>, "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

Is this not a problem with the fragmentation of
packets by the linux box?  The conventional IP stack
is being utilised, and this has been proven to work. 
I expect that there is a problem in the determination
of the value at which to fragment.

IMHO, it is the responsibility of the linux box to
fragement packets according the the capabilities of
the receiving device.  This is why the ARP packets
contain an MREC field.  Before packets are transmitted
the maximum amount of data that can be transmit by the
sending device and maximun data that the receiver can
receive should be compared, and the smaller of these
two should be utilised for fragmentation.  

-Brad

--- Ben Collins <bcollins@debian.org> wrote:
> > > This sounds bogus. Either XP isn't advertising
> it's MTU properly, or we
> > > aren't passing that information along properly
> to linux's eth layer.
> > > Changing the default MTU is just a workaround.
> The real fix is needed
> > > for this.
> > 
> > I've re-read a part of RFC 2734 and it now sounds
> like the MTU should be
> > set by default to the minimum of either the local
> max_rec or 1500
> > (section 4, just before section 4.1). 
> Unfortunately, it doesn't
> > explicitly say this with a "SHALL" or "MUST". 
> Also, it sounds like
> > there is a bug in the WinXP implementation because
> it should always be
> > capable of receiving a packet that is less than or
> equal to its max_rec
> > in size regardless of its MTU.  The MTU should
> only limit the transmit
> > size.  I wonder if WinXP works properly with nodes
> that advertise a
> > max_rec of only 1K rather than 2K.
> 
> I just reread section 4 and it says this:
> 
> 	NOTE: IP-capable nodes may operate with an MTU size
> larger than the
> 	default, but the means by which a larger MTU is
> configured are beyond
> 	the scope of this document.
> 
> So 1500 is the default, but nodes are allowed to
> increase beyond that. I
> think our problem with XP is either XP doesn't
> expect > 1500, or we
> aren't setting up to properly keep this in sync with
> XP.
> 
> -- 
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> Deqo       - http://www.deqo.com/
> 
> 
>
-------------------------------------------------------
> This SF.Net email sponsored by: Free pre-built
> ASP.NET sites including
> Data Reports, E-commerce, Portals, and Forums are
> available now.
> Download today and enter to win an XBOX or Visual
> Studio .NET.
>
http://aspnet.click-url.com/go/psa00100006ave/direct;at.asp_061203_01/01
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
>
https://lists.sourceforge.net/lists/listinfo/linux1394-devel


__________________________________
Do you Yahoo!?
SBC Yahoo! DSL - Now only $29.95 per month!
http://sbc.yahoo.com



