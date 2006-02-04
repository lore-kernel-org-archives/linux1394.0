Message-ID: <43E4A0AC.5000701@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: bus manager contention (was Re: firewire disk write speeds)
References: <43D426CE.2070803@snet.net> <43DA8B63.8040202@s5r6.in-berlin.de> <43DACB11.1070808@snet.net> <43DB3657.3000504@s5r6.in-berlin.de> <fd8d0180601300418u9b3c30ei@mail.gmail.com> <43DE65D8.6020605@s5r6.in-berlin.de> <20060131052012.GA9667@conscoop.ottawa.on.ca> <43DF180E.3050400@s5r6.in-berlin.de> <20060204031214.GB22002@conscoop.ottawa.on.ca>
In-Reply-To: <20060204031214.GB22002@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  4 04:44:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote at linux1394-user:
> OK, here we go: OSX doesn't contend for bus manager, but it _does_ do
> gap count optimization.  This is on OSX Tiger pcilynx.  I have no reason
> to suspect other versions of OSX or other chipsets are different.

Just checked OS X 10.3.9 on a PowerBook with CardBus card (onboard port 
burnt out a while ago). It sets the bus options flags IRMC, CMC, ISC, 
BMC, PMC. While connected to a Linux box functioning as IRM, the IRM's 
BUS_MANAGER_ID register contained 0x3f (no bus manager present) 
according to what gscanbus read. Same when the PowerBook was IRM.

Windows XP "Professional" actually sets BUS_MANAGER_ID to its phy ID 
when being IRM --- but not if a Linux box is IRM. Either the Linux box 
failed to act properly on an attempt of Windows to lock/compare/swap the 
BUS_MANAGER_ID, or Windows didn't attempt to do so. Since BUS_MANAGER_ID 
is handled by the physical response unit of OHCI chips, I have no way to 
verify whether one or the other is true. I suspect the latter to be true.

If we are going to implement more bus management features, the most 
interoperable _and_ compliant way would IMO be to implement bus manager 
contention according to the spec but to perform it only if the local 
node is IRM. This is because a remote node might wrongly assume it was 
bus manager while only being IRM. OTOH it is reasonable to assume that 
remote nodes do not peform bus manager functions if they did not contend 
for it _and_ did not become IRM.
-- 
Stefan Richter
-=====-=-==- --=- --=--
http://arcgraph.de/sr/



