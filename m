Message-ID: <485A8B41.8070201@s5r6.in-berlin.de>
Date: Thu, 19 Jun 2008 18:37:21 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/2] ieee1394: Kconfig menu touch-up
References: <tkrat.e8d86d7d304b0005@s5r6.in-berlin.de>	
	<tkrat.57b015762839f264@s5r6.in-berlin.de>	
	<20080614150153.6186.qmail@stuge.se>
	<4853E995.1070200@s5r6.in-berlin.de>
	<1213869203.24577.0.camel@sxpert.obs.ujf-grenoble.fr>
In-Reply-To: <1213869203.24577.0.camel@sxpert.obs.ujf-grenoble.fr>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Rapha=EBl_Jacquot?= <sxpert@sxpert.org>
Cc: linux1394-devel@lists.sourceforge.net

Raphaël Jacquot wrote:
> On Sat, 2008-06-14 at 17:53 +0200, Stefan Richter wrote:
>> A problem is that libraw1394 does _not_ work with juju out of the box, 
>> unless the user has a distribution which already supports it, i.e. 
>> Fedora, or Gentoo (with the need to set a use flag).  So, the current 
>> status of raw1394 vs. firewire-core can hardly be captured in a single 
>> sentence.
> 
> same goes with debian Sid. it's impossible to use any DV video related
> software on it

Please file an update request for Debian's libraw1394 package.  Since
they apparently ship the experimental FireWire stack by default, ask
them kindly to ship Dan Dennedy's very latest libraw1394 prerelease code
too.  This is now able to transparently work with either stack.

The necessary pointer is in the Kconfig help text.

Of course, what remains as a problem for Debian users after such an
update are the current bugs and device incompatibilities of the new
stack.  But with the new libraw1394, vigilant users who know how to
reconfigure the kernel can at least switch back to the old drivers
without having to change the userland.

Should the Debian libraw1394 package maintainer(s) encounter any
integration issue with the libraw1394 prerelease version, Dan and the
rest of us here at the list would appreciate feedback.

Sorry for the mess.  The expectation here is that it all pays off in the
long run.
-- 
Stefan Richter
-=====-==--- -==- =--==
http://arcgraph.de/sr/



