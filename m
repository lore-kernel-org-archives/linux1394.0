Subject: Re: finding the busmgr (was Re: best snv stack version for
	a	2.4.25 kernel?)
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <40637C01.3010805@controlnet.com>
References: <200403252252.i2PMqer5013605@einhorn.in-berlin.de>
	 <1080259111.5998.86.camel@stevek.sncorp.intranet.com>
	 <40637C01.3010805@controlnet.com>
Message-Id: <1080262805.5998.144.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 25 17:01:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, andersen@codepoet.org

On Thu, 2004-03-25 at 16:40, Mark Knecht wrote:
> Steve Kinneberg wrote:
> 
> > There's not a whole lot of code that uses busmgr_id.  Right now it is
> > set to -1 after a bus reset, is looked at by one part of the IRM code,
> > and printed when /proc/bus/ieee1394/devices is read.
> > 
> 
> I presume this probably would matter in your Ethernet over 1394 code 
> where you expect to be hooking up to Win XP? In that case you're pretty 
> much guaranteed that there would be an existing IRM and Bus Manager when 
> you attach the Linux box to an operating bus, correct?

No.  IP over 1394 doesn't care about the bus manager.  The only thing
from the IRM that it cares about is the broadcast channel which requires
an IRM compliant with 1394a-2000 (1394-1995 lacks the specification for
the broadcast channel).  The only affect that a bus manager will have on
IP over 1394 is improved performance through gap count optimization, but
that has no impact on the eth1394 driver design or code.

The biggest part about communicating with WinXP in eth1394 has been
setting up the ConfigROM entries when the eth1394 driver is loaded and
removing the ConfigROM entries when eth1394 is unloaded.

> 
> - Mark
-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





