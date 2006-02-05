Message-ID: <43E683F1.4010108@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: bus manager contention (was Re: firewire disk write speeds)
References: <43D426CE.2070803@snet.net> <43DA8B63.8040202@s5r6.in-berlin.de> <43DACB11.1070808@snet.net> <43DB3657.3000504@s5r6.in-berlin.de> <fd8d0180601300418u9b3c30ei@mail.gmail.com> <43DE65D8.6020605@s5r6.in-berlin.de> <20060131052012.GA9667@conscoop.ottawa.on.ca> <43DF180E.3050400@s5r6.in-berlin.de> <20060204031214.GB22002@conscoop.ottawa.on.ca> <43E4A0AC.5000701@s5r6.in-berlin.de> <20060205212452.GI22002@conscoop.ottawa.on.ca>
In-Reply-To: <20060205212452.GI22002@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  5 15:07:02 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
> On Sat, Feb 04, 2006 at 01:40:12PM +0100, Stefan Richter wrote:
>>Just checked OS X 10.3.9 on a PowerBook with CardBus card (onboard port 
>>burnt out a while ago). It sets the bus options flags IRMC, CMC, ISC, 
>>BMC, PMC.
[...]
> Where are you seeing this?  I've never seen it set BMC or PMC.  Are you
> looking at config ROM (408 from memory) or something else?

Yes, at the ROM, particularly the bus info block which is indeed at 
offset 0x408. I actually looked at the sysfs attribute created by 
nodemgr from the bus options. But gscanbus reads of course the same.
-- 
Stefan Richter
-=====-=-==- --=- --=-=
http://arcgraph.de/sr/



