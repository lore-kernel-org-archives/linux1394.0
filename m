From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: bus manager contention (was Re: firewire disk write speeds)
Message-ID: <20060205212452.GI22002@conscoop.ottawa.on.ca>
References: <43D426CE.2070803@snet.net> <43DA8B63.8040202@s5r6.in-berlin.de> <43DACB11.1070808@snet.net> <43DB3657.3000504@s5r6.in-berlin.de> <fd8d0180601300418u9b3c30ei@mail.gmail.com> <43DE65D8.6020605@s5r6.in-berlin.de> <20060131052012.GA9667@conscoop.ottawa.on.ca> <43DF180E.3050400@s5r6.in-berlin.de> <20060204031214.GB22002@conscoop.ottawa.on.ca> <43E4A0AC.5000701@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <43E4A0AC.5000701@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  5 13:27:04 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Feb 04, 2006 at 01:40:12PM +0100, Stefan Richter wrote:

> Just checked OS X 10.3.9 on a PowerBook with CardBus card (onboard port 
> burnt out a while ago). It sets the bus options flags IRMC, CMC, ISC, 
> BMC, PMC. While connected to a Linux box functioning as IRM, the IRM's 
> BUS_MANAGER_ID register contained 0x3f (no bus manager present) 
> according to what gscanbus read. Same when the PowerBook was IRM.

Where are you seeing this?  I've never seen it set BMC or PMC.  Are you
looking at config ROM (408 from memory) or something else?

> Windows XP "Professional" actually sets BUS_MANAGER_ID to its phy ID 
> when being IRM --- but not if a Linux box is IRM. Either the Linux box 
> failed to act properly on an attempt of Windows to lock/compare/swap the 
> BUS_MANAGER_ID, or Windows didn't attempt to do so. Since BUS_MANAGER_ID 
> is handled by the physical response unit of OHCI chips, I have no way to 
> verify whether one or the other is true. I suspect the latter to be true.

If you can get a pcilynx card in there somewhere, nosy will help.. I'll
try this if I ever get access to a Windows 1394 machine.

> If we are going to implement more bus management features, the most 
> interoperable _and_ compliant way would IMO be to implement bus manager 
> contention according to the spec but to perform it only if the local 
> node is IRM. This is because a remote node might wrongly assume it was 
> bus manager while only being IRM. OTOH it is reasonable to assume that 
> remote nodes do not peform bus manager functions if they did not contend 
> for it _and_ did not become IRM.

Probably.. What'll likely happen is whoever gets around to implementing
this will do whatever they think is best, and then we'll improve it
based on bug reports :)

Cheers,
Jody

> -- 
> Stefan Richter
> -=====-=-==- --=- --=--
> http://arcgraph.de/sr/
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: Splunk Inc. Do you grep through log files
> for problems?  Stop!  Download the new AJAX search engine that makes
> searching your log files as easy as surfing the  web.  DOWNLOAD SPLUNK!
> http://sel.as-us.falkag.net/sel?cmd=lnk&kid=103432&bid=230486&dat=121642
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



