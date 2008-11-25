Message-ID: <492C8DF1.3090300@tlinx.org>
Date: Tue, 25 Nov 2008 15:44:49 -0800
From: Linda Walsh <lkml@tlinx.org>
MIME-Version: 1.0
Subject: Re: 1394 util to tell you connection speed (400 v. 800)?
References: <4929FB1A.1010604@tlinx.org> <492A5957.9090107@s5r6.in-berlin.de>
In-Reply-To: <492A5957.9090107@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Linda Walsh wrote:
>   
>> Is there an easy way to tell if a device has connected at 400Mb vs. 800Mb?
>>     
>
> Yes, from the connectors and cables used and the product descriptions.
---
    So if the manufacturer has accidentally or purposefully used a cheaper
part somewhere in the external device or the board, it would function at 800
just because the box said so?  Ever heard the phrase, "trust but verify"?
:-)

   
> With one exception:  I have seen a FireWire 800 card with two 9-pin
> connectors and one 6-pin connector which wrongly uses the 6-pin
> connector at S800 if this is connected with a 6-pin to 9-pin cable to a
> FireWire 800 device.
>   
---
   ???  You are saying the FW800 card "speaks" at 800Mb/s over a 6-pin
cable?  Or that it just tries to?  I.e. messages emitted by the old
or new drivers say '800', but you know it had to be 400 because of the
cable being used?
> What hardware do you use, which kernel, which driver stack (ieee1394 or
> firewire), which method of performance measurements?
>   
Am using a Venus 3.5 HD enclosure and some brand-X card that lspci reads
as a TI TSB82A2 IEEE-13943b Link Layer.  The Venus enclosure is
about 18-24 months old, and has 3 connectors USB2, FW400 & FW800.  It
supports 2 disks that can be used in single or RAID-0 format (and I
think RAID-1&JBOD).  I seem to remember the Seagate 400GB drives I
currently have inside them, would get around 60-70MB/s read using
hdparm -t --direct, or using dd with direct I/O.  I'm was sorta hoping
to get in the 90's(MB/s) with a RAID-0 and FW-800. 
> If you use the old ieee1394 and it is an SBP-2 device (storage device),
> have a look at the initialization messages from sbp2 in the output of
> "dmesg" from the moment on when the disk was plugged in.  E.g.:
> ieee1394: sbp2: Node 0-00:1023: Max speed [S800] - Max payload [4096]
>
> If you use the new drivers, you get the speed logged for every type of
> device except hubs or repeaters:
> Nov 24 08:22:44 stein firewire_core: created device fw1: GUID
> 00101003ae0001e0, S800
>
> These speeds reflect the actual connection speed due to the PHY speeds
> across all cable hubs between PC and device and due to link speed of PC
> and device.
>   
Yeah...




