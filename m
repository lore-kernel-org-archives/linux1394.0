Message-ID: <417736B5.7070009@osdl.org>
From: "Randy.Dunlap" <rddunlap@osdl.org>
MIME-Version: 1.0
Subject: Re: [PATCH] eth1394: dev file [Report about error: unknown bus]
References: <1098244606.7230.7.camel@blaze.homeip.net>	 <20041020042704.GA12210@vrfy.org>	 <1098250425.4907.16.camel@blaze.homeip.net>	 <20041020131717.GB13394@vrfy.org>	 <1098294298.4902.4.camel@blaze.homeip.net>	 <20041020204411.GA14403@vrfy.org>  <4176F441.9040806@osdl.org> <1098331787.5381.5.camel@blaze.homeip.net>
In-Reply-To: <1098331787.5381.5.camel@blaze.homeip.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 20 21:19:59 2004
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Paul Blazejowski <paulb@blazebox.homeip.net>
Cc: Kay Sievers <kay.sievers@vrfy.org>, linux-hotplug-devel@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

Paul Blazejowski wrote:
> On Wed, 2004-10-20 at 16:26 -0700, Randy.Dunlap wrote:
> 
>>Kay Sievers wrote:
>>
>>>On Wed, Oct 20, 2004 at 01:44:58PM -0400, Paul Blazejowski wrote:
>>>
>>>
>>>>On Wed, 2004-10-20 at 15:17 +0200, Kay Sievers wrote:
>>>>
>>>>
>>>>
>>>>>>'/class/net/eth1' properly (no device symlink) or the sysfs-support of
>>>>>>your device's driver needs to be fixed
>>>>>
>>>>>What driver creates the eth1 device? It needs to crete the "device" symlink
>>>>>and the maintainer should know.
>>>>
>>>>eth1      Link encap:UNSPEC  HWaddr
>>>>8A-1C-C7-FF-FF-00-20-ED-00-00-00-00-00-00-00-00
>>>>
>>>>is created by the eth1394 driver.
>>>
>>>
>>>[CC: to the 1394 devel-list]
>>>
>>>The eth1394.c driver needs to create the symlinks in its sysfs
>>>representation to get support for modern userspace integration.
>>>Most networkd drivers use:
>>>
>>>  SET_NETDEV_DEV(dev, &pdev->dev);
>>>
>>>to do that.
>>
>>Paul,
>>Can you test this patch, please?
>>
>>Thanks,
> 
> 
> Randy applied the patch to kernel 2.6.9 and now eth1394 creates symlink
> under /sys/class/net/eth2
> 
> lrwxrwxrwx  1 root root    0 2004-10-20 23:58 device
> -> ../../../devices/pci0000:00/0000:00:0d.0/fw-host0/
> 
> Thank you,
> 
> Paul

So is this correct?  Does it do the right thing?

-- 
~Randy



