Message-ID: <3F74686A.2040203@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Per host 1394 address space allocation
References: <1064523061.6656.9.camel@stevek.sncorp.intranet.com>
In-Reply-To: <1064523061.6656.9.camel@stevek.sncorp.intranet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 26 09:27:06 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Ben Collins <bcollins@debian.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Steve Kinneberg wrote:
> Ben,
> Here's a patch that has what I'm thinking of for allocating 1394 space
> on a per host basis.  I applies to branches/config-rom-2.4 only. 
> Although, there is no reason it can be ported to trunk as it does not
> depend on anything special in the config-rom-2.4 branch.
> 
> As a memory refresher, this is needed in case a system has a PCILynx
> adapter and an OHCI adapter and the ConfigROM gets enough stuff in it
> where the PCILynx ConfigROM needs an extended area and the OHCI
> ConfigROM does not because the PCILynx starts out with more stuff in the
> ConfigROM than OHCI.

Why not just scrap the pci-lynx rom and use the same rom contents for 
all types of host adapters? After all, the config rom is there to 
advertise the software capabilities of the device, not the make and 
model of the 1394 chipset.  Also, stuff such as node unique ID leaf, 
which is in the pci-lynx rom, is deprecated.

I'm not saying your per-host address allocation isn't needed, just that 
for this problem there may be a better solution.

Kristian

(Steve: sorry for posting this twice, by accident I sent my first reply 
to you only)





