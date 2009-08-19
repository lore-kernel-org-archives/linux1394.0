Message-ID: <4A8C7815.1020208@s5r6.in-berlin.de>
Date: Thu, 20 Aug 2009 00:09:25 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: PCIe support
References: <DF8DB862-C8C3-4FBF-8EE3-1930E646C19E@mhlabs.com>
	<4A81EAB5.4050303@s5r6.in-berlin.de>
	<4A81EE75.9030904@s5r6.in-berlin.de>
	<AFEA3942-6CC1-4118-A4ED-DD8109248D7A@mhlabs.com>
	<4A8BE9A9.2050501@s5r6.in-berlin.de>
	<55D5AF73-87CD-4A6F-B626-5213B3D73DC4@mhlabs.com>
In-Reply-To: <55D5AF73-87CD-4A6F-B626-5213B3D73DC4@mhlabs.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

B.J. Buchalter wrote:
> On Aug 19, 2009, at 8:01 AM, Stefan Richter wrote:
>> (I for one have a 1394b PCIe card from Sunix, based on TSB82AA2 and a 
>> TI 3-port 1394b PHY and a TI XIO2??? PCI--PCIe bridge, and this card 
>> performed fine with an Intel 945GT based mainboard and an AMD 780G 
>> based mainboard.)
> 
> What does "performed fine" mean in this context? The same as PCI, or 
> just not noticably bad.

As good as PCI, or better than PCI if compared with a pure PCI based 
system (i.e. like in the old times with a single shared PCI bus).

A TSB82AA2 based CardBus card in the very same box used to perform about 
the same, but lately this card doesn't work stable anymore.  Seems to be 
damaged.

A quick test with the Sunix card and an OXUF936 based RAID-5 on the 780G 
box:  Five runs of hdparm -tT shows 58...61 MB/s normally, 60...68 MB/s 
after modprobe sbp2 serialize_io=0.

And a write test (filesystem is ext4, 77% full):
# dd if=/dev/zero of=test bs=16M count=256 conv=fdatasync
35 MB/s normally, 42 MB/s with serialize_io=0

(I get arbitrarily large numbers without fdatasync because there is 
plenty of RAM.)

And with a OXUF924 based 2.5" HDD:
hdparm:
59...67 MB/s normally, 60...64 MB/s with serialize_io = 0
dd (filesystem is hfsplus, 5% full):
45 MB/s normally, 46 MB/s with serialize_io=0

(Note to self:  This RAID box calls for the serialize_io=0 feature to be 
implemented in firewire-sbp2 too.)

FireWire 400 read and write performance of the Sunix card is the same as 
with my bunch of 1394a controllers.  (1394a CardBus controllers excepted 
because all the ones which I have are handicapped with an async packet 
payload limit of 1024 bytes, i.e. more protocol overhead.)
-- 
Stefan Richter
-=====-==--= =--- =-=--
http://arcgraph.de/sr/



