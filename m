Message-ID: <4A81EE75.9030904@s5r6.in-berlin.de>
Date: Wed, 12 Aug 2009 00:19:33 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: PCIe support
References: <DF8DB862-C8C3-4FBF-8EE3-1930E646C19E@mhlabs.com>
	<4A81EAB5.4050303@s5r6.in-berlin.de>
In-Reply-To: <4A81EAB5.4050303@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> B.J. Buchalter wrote:
>> Does the current version of the FireWire drivers support PCIe yet?
> 
> To a device driver like ohci1394 or firewire-ohci, PCI and PCIe are 
> indistinguishable.  The kernel's platform code discovers PCI and PCIe 
> devices, then calls driver probe methods according to device IDs.  The 
> platform code is also responsible to deal with bus bridges (PCI--PCI, 
> PCI--CardBus, PCIe--PCI, and whatever other permutations); to device 
> drivers, bridges are entirely transparent.

PS:  Here I've got an AMD RS780 based box with the full range of 1394 
PCI/PCIe controllers:  Native PCIe;  PCI controllers behind PCIe--PCI 
bridge;  CardBus controllers behind PCI--CardBus bridge behind PCIe--PCI 
bridge.  :-)
-- 
Stefan Richter
-=====-==--= =--- -==--
http://arcgraph.de/sr/



