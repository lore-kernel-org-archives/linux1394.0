From: Andrew de Quincey <adq_dvb@lidskialf.net>
Subject: Re: [PATCH] make nforce2 firewire work on Epox 8RDA+ motherboards
References: <NDBBLGIKBJENLAMOLFHGIEOGDJAB.mknecht@controlnet.com> <200310282148.43943.adq_dvb@lidskialf.net> <20031028221658.GI7904@phunnypharm.org>
In-Reply-To: <20031028221658.GI7904@phunnypharm.org>
MIME-Version: 1.0
Message-Id: <200310282237.13654.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 28 14:42:10 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Mark Knecht <mknecht@controlnet.com>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Tuesday 28 October 2003 22:16, Ben Collins wrote:
> On Tue, Oct 28, 2003 at 09:48:43PM +0000, Andrew de Quincey wrote:
> > This patch is against the latest SVN version of ieee1394. Patches against
> > latest development versions of the 2.4/2.6 kernels in a short while and
> > will be crossposted to LKML.
> >
> > Basically, it just turns off the Disabled bit for each firewire port on
> > the PHY device.
>
> Does this have any side affects? (please don't cross post to LKML,
> there's no need)

Agh, sorry, got your message too late :(

It doesn't have any side effects for me. The only I can think of is the one 
Mark suggested: the power situation on laptops.. see my other message for a 
possible workaround.




