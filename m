Subject: Re: some notes on eth1394 testing
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030626134439.GN8208@phunnypharm.org>
References: <A11077E28200D51182EA00D0B775525306A57F16@xin02.india.hp.com> 
	<20030626134439.GN8208@phunnypharm.org>
Message-Id: <1056645350.26642.7745.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 26 09:36:10 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: "KR,RAMAPRASAD   (HP-India,ex2)" <ramaprasad.kr@hp.com>, "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-06-26 at 06:44, Ben Collins wrote:
> On Thu, Jun 26, 2003 at 04:00:37PM +0530, KR,RAMAPRASAD (HP-India,ex2) wrote:
> > Hi Steve,
> > 
> > We've been doing some testing with the SVN 961 (linux-2.4 branch) version of
> > code and given below are some notes:
> > 
> > 1. MTU
> >    ===
> > 
> > The eth1394 driver advertises an MTU of 2032 to the above layer. This causes
> > a problem when interoperating with XP. The ip1394 driver on XP seems to be
> > setting the MTU to 1500. 
> > 
> > Because of that, when ping we XP with a pkt size of say 4096, the IP layer
> > on Linux will fragment it based on the MTU of 2032 and send out IP dgrams >
> > 1500 bytes. And it looks like when that happens XP does not like it and
> > we'll not get any response back at all. Setting the MTU to 1500 in eth1394
> > solves the problem.
> > 
> > So, I feel to interoperate properly with XP we'll need to set the MTU to
> > 1500.
> 
> This sounds bogus. Either XP isn't advertising it's MTU properly, or we
> aren't passing that information along properly to linux's eth layer.
> Changing the default MTU is just a workaround. The real fix is needed
> for this.

I've re-read a part of RFC 2734 and it now sounds like the MTU should be
set by default to the minimum of either the local max_rec or 1500
(section 4, just before section 4.1).  Unfortunately, it doesn't
explicitly say this with a "SHALL" or "MUST".  Also, it sounds like
there is a bug in the WinXP implementation because it should always be
capable of receiving a packet that is less than or equal to its max_rec
in size regardless of its MTU.  The MTU should only limit the transmit
size.  I wonder if WinXP works properly with nodes that advertise a
max_rec of only 1K rather than 2K.

[...snip...]

> > I have attached the diff between 961 and our modified version which I guess
> > will better describe some of the changes mentioned above. [Please ignore the
> > verbose printfs that have been added for debugging].

I noticed in your patch that you enable multicast.  Multicast datagrams
addressed to 224.0.0.1 and 224.0.0.2 can only use the BROADCAST_CHANNEL
which the code can currently handle.  However, other multicast group
addresses may use a different channel and so MCAP support must be added
to eth1394 to support the other channels.  You may want to note near the
top of the code that limited multicast has been added and will only work
with the 2 specific addresses.

> 
> I'll commit some of your patch.

Thanks, Ben.
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




