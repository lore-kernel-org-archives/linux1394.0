From: Ben Collins <bcollins@debian.org>
Subject: Re: some notes on eth1394 testing
Message-ID: <20030626153048.GQ8208@phunnypharm.org>
References: <A11077E28200D51182EA00D0B775525306A57F16@xin02.india.hp.com> <20030626134439.GN8208@phunnypharm.org> <1056645350.26642.7745.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1056645350.26642.7745.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 26 09:43:15 2003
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

Maybe this is an ethernet compatibility issue. So that packets can be
forwarded over 10/100 ethernet more easily.

> > > I have attached the diff between 961 and our modified version which I guess
> > > will better describe some of the changes mentioned above. [Please ignore the
> > > verbose printfs that have been added for debugging].
> 
> I noticed in your patch that you enable multicast.  Multicast datagrams
> addressed to 224.0.0.1 and 224.0.0.2 can only use the BROADCAST_CHANNEL
> which the code can currently handle.  However, other multicast group
> addresses may use a different channel and so MCAP support must be added
> to eth1394 to support the other channels.  You may want to note near the
> top of the code that limited multicast has been added and will only work
> with the 2 specific addresses.

Good point. I'll add this comment.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



