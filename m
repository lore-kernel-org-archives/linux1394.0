From: Andrew de Quincey <adq_dvb@lidskialf.net>
Subject: Re: 2.6.0-test7 nforce2 ipod problem
References: <200310170024.01678.adq_dvb@lidskialf.net> <20031026221408.GD7904@phunnypharm.org> <1067214438.1747.9.camel@Wizard.knechthome.com>
In-Reply-To: <1067214438.1747.9.camel@Wizard.knechthome.com>
MIME-Version: 1.0
Message-Id: <200310270951.13472.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 27 01:55:17 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <markknecht@comcast.net>, Ben Collins <bcollins@debian.org>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Monday 27 October 2003 00:27, Mark Knecht wrote:
> On Sun, 2003-10-26 at 14:14, Ben Collins wrote:
> > On Sun, Oct 26, 2003 at 11:54:38AM -0800, Mark Knecht wrote:
> > > On Sun, 2003-10-26 at 11:08, Ben Collins wrote:
> > > > Further proof to blame the nForce. Let me see if I can get some info
> > > > about this from my nVidia contact.
> > >
> > > But he said that dual-booted on the same machine it worked fine under
> > > Windows XP. Why do we think it's the nForce OHCI controller if it works
> > > correctly under Windows?
> >
> > That doesn't mean that the nForce drivers under XP don't compensate for
> > this problem...it doesn't mean that the XP ohci1394 driver doesn't have
> > a workaround. We already know of one workaround we've had to do just for
> > nForce.
>
> Ben,
>    I'm not saying that chips, including nForce OHCI chips, don't have
> bugs. All chips have bugs of one type or another. I also understand that
> a single driver from M$ can compensate for problems in each chip that
> they support. (I did not read that there was an 'nForce' OHCI driver
> under XP, but maybe I missed that. I thought he's just using M$'s
> drivers.)

Please note I installed the nforce2 chipset drivers onto windows. This may 
have included specific chipset support. I'll check in a mo.

>    It's also *possible* (but not likely) that the nForce chip is doing
> something *right* that previous devices haven't, and the Linux driver
> wouldn't handle that either.
>
>    However, according to Andrew's responses, he said it works correctly
> under Win XP *and* 2.4.22. This seems to be an issue for him only under
> 2.6. Since the silicon is common, and 2.4.22 works, it sounds like 2.6
> support is broken somehow.

Ah no, the 2.4.22 was confusion on my part; I replaced my motherboard 
recently, and forgot that it was working OK on the prevous (non-noforce2 
motherboard) with ieee1394 expansion card.




