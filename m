Message-ID: <43E6DE4B.2060600@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: bus manager contention (was Re: firewire disk write speeds)
References: <43DACB11.1070808@snet.net> <43DB3657.3000504@s5r6.in-berlin.de> <fd8d0180601300418u9b3c30ei@mail.gmail.com> <43DE65D8.6020605@s5r6.in-berlin.de> <20060131052012.GA9667@conscoop.ottawa.on.ca> <43DF180E.3050400@s5r6.in-berlin.de> <20060204031214.GB22002@conscoop.ottawa.on.ca> <43E4A0AC.5000701@s5r6.in-berlin.de> <20060205212452.GI22002@conscoop.ottawa.on.ca> <43E683F1.4010108@s5r6.in-berlin.de> <20060206035619.GL22002@conscoop.ottawa.on.ca>
In-Reply-To: <20060206035619.GL22002@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  5 21:32:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
> scjody@gribbl:/sys/bus/ieee1394/devices/0050e4fffe905964$ cat bus_options 
> IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(4) LSPD(0) MAX_REC(2048) MAX_ROM(0) CYC_CLK_ACC(0)
> 
> OSX 10.4.something, pcilynx.  I'll stick an ohci card in there at some
> point.

Maybe they disable some bus management functionality on 1394-1995 
hardware. Although I don't see a strict reason for doing so.
-- 
Stefan Richter
-=====-=-==- --=- --==-
http://arcgraph.de/sr/



