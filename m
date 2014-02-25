Message-ID: <530CCBC1.6060703@hurleysoftware.com>
Date: Tue, 25 Feb 2014 11:58:41 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: read_phy_reg failures
References: <20140131183504.GC3312@redhat.com>	<1392663971-4379-1-git-send-email-peter@hurleysoftware.com>	<20140221212146.GB25817@redhat.com>	<530B61D1.3070402@hurleysoftware.com>
	<20140225030440.6ddc4176@stein>
In-Reply-To: <20140225030440.6ddc4176@stein>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On 02/24/2014 09:04 PM, Stefan Richter wrote:
> On Feb 24 Peter Hurley wrote:
>> On 02/21/2014 04:21 PM, Jay Fenlason wrote:
>>> I tried your tracing patch on one of the problematic machines.
> [...]
>> Yes, very helpful. [ In fact, it'd be great if I could get data for
>> other hardware with this test patch from other community members :) ]
>
> I am wondering whether
>    - O2Micro PCIe combo controllers in Dell laptops
>      (https://bugzilla.kernel.org/show_bug.cgi?id=43247, I don't have one
>      of those),

Possibly, but this could also be a design oversight that requires sdhci and
firewire to be initialized serially (eg., concurrent initialization
could exceed the designed max current draw).

>    - ALi PCI link layer controllers plus separate phy
>      (https://bugzilla.kernel.org/show_bug.cgi?id=10935, I have got one
>      with TSB41AB3, but don't have time to play with it)
> are somehow affected by those phy--link interface bringup timings.

I would not mess with that adapter. Bus undercurrent could end
badly for the whole machine.

Regards,
Peter Hurley




