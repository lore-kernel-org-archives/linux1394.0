From: Ben Collins <bcollins@debian.org>
Subject: Re: some notes on eth1394 testing
Message-ID: <20030628144831.GE501@phunnypharm.org>
References: <A11077E28200D51182EA00D0B775525306A57F16@xin02.india.hp.com> <20030626134439.GN8208@phunnypharm.org> <1056645350.26642.7745.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1056645350.26642.7745.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 28 09:17:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: "KR,RAMAPRASAD  (HP-India,ex2)" <ramaprasad.kr@hp.com>, "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

> > This sounds bogus. Either XP isn't advertising it's MTU properly, or we
> > aren't passing that information along properly to linux's eth layer.
> > Changing the default MTU is just a workaround. The real fix is needed
> > for this.
> 
> I've re-read a part of RFC 2734 and it now sounds like the MTU should be
> set by default to the minimum of either the local max_rec or 1500
> (section 4, just before section 4.1).  Unfortunately, it doesn't
> explicitly say this with a "SHALL" or "MUST".  Also, it sounds like
> there is a bug in the WinXP implementation because it should always be
> capable of receiving a packet that is less than or equal to its max_rec
> in size regardless of its MTU.  The MTU should only limit the transmit
> size.  I wonder if WinXP works properly with nodes that advertise a
> max_rec of only 1K rather than 2K.

I just reread section 4 and it says this:

	NOTE: IP-capable nodes may operate with an MTU size larger than the
	default, but the means by which a larger MTU is configured are beyond
	the scope of this document.

So 1500 is the default, but nodes are allowed to increase beyond that. I
think our problem with XP is either XP doesn't expect > 1500, or we
aren't setting up to properly keep this in sync with XP.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



