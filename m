Subject: Re: 2.6.0-test7 nforce2 ipod problem
From: Mark Knecht <markknecht@comcast.net>
In-Reply-To: <20031026221408.GD7904@phunnypharm.org>
References: <200310170024.01678.adq_dvb@lidskialf.net>
	 <200310230136.22824.adq_dvb@lidskialf.net>
	 <200310261655.00647.adq_dvb@lidskialf.net>
	 <200310261740.42958.adq_dvb@lidskialf.net>
	 <20031026190857.GC7904@phunnypharm.org>
	 <1067198078.1808.1.camel@Wizard.knechthome.com>
	 <20031026221408.GD7904@phunnypharm.org>
Message-Id: <1067214438.1747.9.camel@Wizard.knechthome.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 26 16:28:12 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Andrew de Quincey <adq_dvb@lidskialf.net>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Sun, 2003-10-26 at 14:14, Ben Collins wrote:
> On Sun, Oct 26, 2003 at 11:54:38AM -0800, Mark Knecht wrote:
> > On Sun, 2003-10-26 at 11:08, Ben Collins wrote:
> > 
> > > Further proof to blame the nForce. Let me see if I can get some info
> > > about this from my nVidia contact.
> > 
> > But he said that dual-booted on the same machine it worked fine under
> > Windows XP. Why do we think it's the nForce OHCI controller if it works
> > correctly under Windows?
> 
> That doesn't mean that the nForce drivers under XP don't compensate for
> this problem...it doesn't mean that the XP ohci1394 driver doesn't have
> a workaround. We already know of one workaround we've had to do just for
> nForce.

Ben,
   I'm not saying that chips, including nForce OHCI chips, don't have
bugs. All chips have bugs of one type or another. I also understand that
a single driver from M$ can compensate for problems in each chip that
they support. (I did not read that there was an 'nForce' OHCI driver
under XP, but maybe I missed that. I thought he's just using M$'s
drivers.)

   It's also *possible* (but not likely) that the nForce chip is doing
something *right* that previous devices haven't, and the Linux driver
wouldn't handle that either. 

   However, according to Andrew's responses, he said it works correctly
under Win XP *and* 2.4.22. This seems to be an issue for him only under
2.6. Since the silicon is common, and 2.4.22 works, it sounds like 2.6
support is broken somehow.

   What am I missing?

- Mark

> 
> He also said that things work differently under Linux based on how the
> iPod handles the power-on of the machine, before Linux even boots. That
> correlation tells me that the nForce ohci chipset isn't doing something
> that we normally expect ohci chips to do at initialization.




