Message-Id: <AFEA3942-6CC1-4118-A4ED-DD8109248D7A@mhlabs.com>
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <4A81EE75.9030904@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v936)
Subject: Re: PCIe support
Date: Tue, 18 Aug 2009 15:36:49 -0400
References: <DF8DB862-C8C3-4FBF-8EE3-1930E646C19E@mhlabs.com>
	<4A81EAB5.4050303@s5r6.in-berlin.de>
	<4A81EE75.9030904@s5r6.in-berlin.de>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


On Aug 11, 2009, at 6:19 PM, Stefan Richter wrote:

> Stefan Richter wrote:
>> B.J. Buchalter wrote:
>>> Does the current version of the FireWire drivers support PCIe yet?
>> To a device driver like ohci1394 or firewire-ohci, PCI and PCIe are  
>> indistinguishable.  The kernel's platform code discovers PCI and  
>> PCIe devices, then calls driver probe methods according to device  
>> IDs.  The platform code is also responsible to deal with bus  
>> bridges (PCI--PCI, PCI--CardBus, PCIe--PCI, and whatever other  
>> permutations); to device drivers, bridges are entirely transparent.
>
> PS:  Here I've got an AMD RS780 based box with the full range of  
> 1394 PCI/PCIe controllers:  Native PCIe;  PCI controllers behind  
> PCIe--PCI bridge;  CardBus controllers behind PCI--CardBus bridge  
> behind PCIe--PCI bridge.  :-)

Ok -- as with the PCI problem I was seeing, this appears to have been  
specific to the board I am using -- a problem with the initialization  
of the PCI busses. I have resolved that and gotten the PCIe card to  
work properly in my system.

One thing that I am seeing with the PCIe card is that the SPB-2 Write  
performance is terrible (roughly 1/12 of what I am seeing with the PCI  
card that uses the same OHCI).

Has anyone done any benchmarking on a standard x86 Linux installation  
and seen this problem (slow SPB-2 performance for an OCHI behind a  
PCIe bridge)?

I am trying to determine if this is a problem with my board (or the  
way that it is configuring the PCIe bridge, or if it is a more generic  
issue.

TIA!

B.J. Buchalter
	





