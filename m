Message-Id: <200312122232.hBCMWgdq032418@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: ieee1394 / sbp2 problem accessing iBook in target disk mode
In-Reply-To: <200312120112.02778.rene.rebe@gmx.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 12 14:33:05 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: rene.rebe@gmx.net
Cc: linux1394-devel@lists.sourceforge.net

On 12 Dec, rene.rebe@gmx.net wrote:
> I tried to access another iBook in target disk mode via the sbp2 driver 
> running a 2.4.22-benh2 kernel. The device (the other iBook) is detected but 
> can not ba accessed properly:

A while ago I could successfully mount an OSX partition of a
TiBook in target disk mode. I do not remember which kernel I
used then, maybe 2.4.19.

> ohci1394: $Rev: 1010 $ Ben Collins <bcollins@debian.org>
> ohci1394_0: Unexpected PCI resource length of 1000!
> ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[40]  MMIO=[f5000000-f50007ff]  Max 
> Packet=[2048]
> ieee1394: Node added: ID:BUS[0-00:1023]  GUID[000a95fffeea7b48]
> ieee1394: Host added: ID:BUS[0-01:1023]  GUID[000a95fffea13034]

Looks good.

> ieee1394: unsolicited response packet received - np

Hm.

> ieee1394: contents: ffc10120 ffc07000 00000000 9ce61184
> sbp2: $Rev: 1010 $ Ben Collins <bcollins@debian.org>
> scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
> blk: queue e5fb0014, I/O limit 4095Mb (mask 0xffffffff)
> ieee1394: sbp2: Logged into SBP-2 device
> ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
> ieee1394: sbp2: Logged into SBP-2 device
> ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
> scsi singledevice 3 0 0 0
> scsi singledevice 1 0 0 0
>   Vendor: AAPL      Model: FireWire Target   Rev: 0000
>   Type:   Direct-Access                      ANSI SCSI revision: 03

Looks even better.

> blk: queue e5e0e214, I/O limit 4095Mb (mask 0xffffffff)
> Attached scsi removable disk sda at scsi1, channel 0, id 0, lun 0
> ieee1394: sbp2: aborting sbp2 command
> 0x00 00 00 00 00 00 
> sda: Unit Not Ready, sense:
> Current 00:00: sns = 70  2
> ASC=3a ASCQ= 0
> Raw sense data:0x70 0x00 0x02 0x00 0x00 0x00 0x00 0x0a 0x00 0x00 0x00 0x00 
> 0x3a 0x00 0x00 0x00 0x00 0x00 
> sda : READ CAPACITY failed.

Bad.

> sda : status = 1, message = 00, host = 0, driver = 08 
> Current sd00:00: sns = 70  2
> ASC=3a ASCQ= 0
> Raw sense data:0x70 0x00 0x02 0x00 0x00 0x00 0x00 0x0a 0x00 0x00 0x00 0x00 
> 0x3a 0x00 0x00 0x00 0x00 0x00 
> sda : block size assumed to be 512 bytes, disk size 1GB.  
>  /dev/scsi/host1/bus0/target0/lun0: I/O error: dev 08:00, sector 0
>  I/O error: dev 08:00, sector 0
>  unable to read partition table

It looks the failure occures at a deeper level, but check your
kernel config if you have Macintosh partition type support. This
is an option in File Systems/ Partition type: CONFIG_MAC_PARTITION

Also try the serialize option of the sbp2 driver. I doubt that
would actually help here but it is easy to try:
modprobe -r sbp2; modprobe sbp2 sbp2_serialize_io=1
-- 
Stefan Richter
-=====-=--== ==-- -==--
http://arcgraph.de/sr/




