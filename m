Date: Tue, 25 Feb 2014 03:04:40 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: read_phy_reg failures
Message-ID: <20140225030440.6ddc4176@stein>
In-Reply-To: <530B61D1.3070402@hurleysoftware.com>
References: <20140131183504.GC3312@redhat.com>
	<1392663971-4379-1-git-send-email-peter@hurleysoftware.com>
	<20140221212146.GB25817@redhat.com>
	<530B61D1.3070402@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On Feb 24 Peter Hurley wrote:
> On 02/21/2014 04:21 PM, Jay Fenlason wrote:
> > I tried your tracing patch on one of the problematic machines.
[...]
> Yes, very helpful. [ In fact, it'd be great if I could get data for
> other hardware with this test patch from other community members :) ]

I am wondering whether
  - O2Micro PCIe combo controllers in Dell laptops
    (https://bugzilla.kernel.org/show_bug.cgi?id=43247, I don't have one
    of those),
  - ALi PCI link layer controllers plus separate phy
    (https://bugzilla.kernel.org/show_bug.cgi?id=10935, I have got one
    with TSB41AB3, but don't have time to play with it)
are somehow affected by those phy--link interface bringup timings.

[...]
> msleep(1) for
> many of my machines is much longer than 1ms since I don't
> use CONFIG_HZ=1000).

CONFIG_HZ is one of the many parameters that I neglect to vary in my own
tests; it's been always 1000 here.
-- 
Stefan Richter
-=====-====- --=- ==--=
http://arcgraph.de/sr/



