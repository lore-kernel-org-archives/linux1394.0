From: Andrew Morton <akpm@osdl.org>
Subject: Re: 2.6.5-rc3-mm1
Message-Id: <20040330221911.08514112.akpm@osdl.org>
In-Reply-To: <20040331060524.GI13168@phunnypharm.org>
References: <1080710943.4050.7.camel@blaze.homeip.net>
	<20040330213715.678ec46f.akpm@osdl.org>
	<20040331060524.GI13168@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 30 22:20:01 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net, paulb@blazebox.homeip.net

Ben Collins <bcollins@debian.org> wrote:
>
> > Guys, is there anything we can do about that mdelay-in-hard-IRQ, or should
> > I just make this warning go away?
> 
> Can you make the warning only enabled with a kernel debug option?

Could, of course.  The this is the only one which has been reported.  I'd
prefer to leave the aptch in for a few weeks, get the coverage and then
just toss it.

> I can take a look at the mdelay thing in the meantime though.

Thanks.  It looks to me like the delay is legit, really.  We obviously need
_some_ sort of delay in there.

One could cut it down to 10 microseconds or so, but given that it only
happens at modprobe time it's not a very important issue.




