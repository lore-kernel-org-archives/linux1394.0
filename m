Message-ID: <4A81EAB5.4050303@s5r6.in-berlin.de>
Date: Wed, 12 Aug 2009 00:03:33 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: PCIe support
References: <DF8DB862-C8C3-4FBF-8EE3-1930E646C19E@mhlabs.com>
In-Reply-To: <DF8DB862-C8C3-4FBF-8EE3-1930E646C19E@mhlabs.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

B.J. Buchalter wrote:
> My system is seeing the PCIe bridge on boot, but it is not seeing the  
> OHCI device behind the bridge.
> 
> Does the current version of the FireWire drivers support PCIe yet?

To a device driver like ohci1394 or firewire-ohci, PCI and PCIe are 
indistinguishable.  The kernel's platform code discovers PCI and PCIe 
devices, then calls driver probe methods according to device IDs.  The 
platform code is also responsible to deal with bus bridges (PCI--PCI, 
PCI--CardBus, PCIe--PCI, and whatever other permutations); to device 
drivers, bridges are entirely transparent.

> If so, is there any specific kernel configuration I need to engage in  
> to enable PCIe support for FireWire beyond enabling the base PCIe  
> support?

I have no idea what might be missing.  Perhaps the guys at 
linuxppc-dev@ozlabs.org can help.
-- 
Stefan Richter
-=====-==--= =--- -=-==
http://arcgraph.de/sr/



