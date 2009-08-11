Message-Id: <7B2CC92D-C51D-43FB-8226-2F67F59511C1@mhlabs.com>
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <4A81EAB5.4050303@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v935.3)
Subject: Re: PCIe support
Date: Tue, 11 Aug 2009 18:12:46 -0400
References: <DF8DB862-C8C3-4FBF-8EE3-1930E646C19E@mhlabs.com>
	<4A81EAB5.4050303@s5r6.in-berlin.de>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


On Aug 11, 2009, at 6:03 PM, Stefan Richter wrote:

> B.J. Buchalter wrote:
>> My system is seeing the PCIe bridge on boot, but it is not seeing  
>> the  OHCI device behind the bridge.
>> Does the current version of the FireWire drivers support PCIe yet?
>
> To a device driver like ohci1394 or firewire-ohci, PCI and PCIe are  
> indistinguishable.  The kernel's platform code discovers PCI and  
> PCIe devices, then calls driver probe methods according to device  
> IDs.  The platform code is also responsible to deal with bus bridges  
> (PCI--PCI, PCI--CardBus, PCIe--PCI, and whatever other  
> permutations); to device drivers, bridges are entirely transparent.

Yeah -- that's what I thought.
>
>> If so, is there any specific kernel configuration I need to engage  
>> in  to enable PCIe support for FireWire beyond enabling the base  
>> PCIe  support?
>
> I have no idea what might be missing.  Perhaps the guys at linuxppc-dev@ozlabs.org 
>  can help.

Ok -- I'll post there.

Thanks again!

B.J. Buchalter





