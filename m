From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] make nforce2 firewire work on Epox 8RDA+ motherboards
Message-ID: <20031028221658.GI7904@phunnypharm.org>
References: <NDBBLGIKBJENLAMOLFHGIEOGDJAB.mknecht@controlnet.com> <200310282131.20210.adq_dvb@lidskialf.net> <200310282148.43943.adq_dvb@lidskialf.net>
Mime-Version: 1.0
In-Reply-To: <200310282148.43943.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 28 14:35:33 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew de Quincey <adq_dvb@lidskialf.net>
Cc: Mark Knecht <mknecht@controlnet.com>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Tue, Oct 28, 2003 at 09:48:43PM +0000, Andrew de Quincey wrote:
> This patch is against the latest SVN version of ieee1394. Patches against 
> latest development versions of the 2.4/2.6 kernels in a short while and will be crossposted 
> to LKML.
> 
> Basically, it just turns off the Disabled bit for each firewire port on the PHY device.

Does this have any side affects? (please don't cross post to LKML,
there's no need)


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



