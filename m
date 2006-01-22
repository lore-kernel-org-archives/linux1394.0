Message-ID: <43D396FF.1030305@xs4all.nl>
From: Mark Brand <brandm@xs4all.nl>
MIME-Version: 1.0
Subject: Re: [PATCH] sbp2: variable status FIFO address (fix login timeout)
References: <tkrat.0b12744529e9c90b@s5r6.in-berlin.de>
In-Reply-To: <tkrat.0b12744529e9c90b@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan 22 06:31:07 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

aStefan Richter wrote:
> sbp2: variable status FIFO address (fix login timeout)
>
>   
[snip]

Stefan,

I reversed the older ALI-specific workaround patch and applied your new
patch. The ALI controller works and the TI controller still works. The
syslog output from plugging in the Argosy HD enclosure follows. There
are lines about "sda:asking for cache data failed" and "sda: got wrong
page", but I suppose these are innocuous.

Thanks,
Mark

ALi Corporation M5253 P1394 OHCI 1.1 Controller:

Jan 22 15:16:24 haydn kernel: ieee1394: Current remote IRM is not
1394a-2000 compliant, resetting...
Jan 22 15:16:24 haydn kernel: ieee1394: Node added: ID:BUS[1-00:1023]
GUID[0030e00e82006829]
Jan 22 15:16:24 haydn kernel: ieee1394: Node changed: 1-00:1023 -> 1-01:1023
Jan 22 15:16:24 haydn kernel: SCSI subsystem initialized
Jan 22 15:16:24 haydn kernel: sbp2: $Rev: 1306 $ Ben Collins
<bcollins@debian.org>
Jan 22 15:16:24 haydn kernel: scsi0 : SCSI emulation for IEEE-1394 SBP-2
Devices
Jan 22 15:16:25 haydn kernel: ieee1394: sbp2: Logged into SBP-2 device
Jan 22 15:16:25 haydn kernel: ieee1394: Node 1-00:1023: Max speed [S400]
- Max payload [2048]
Jan 22 15:16:25 haydn kernel:   Vendor: WDC WD20  Model:
00JB-00EVA0       Rev:
Jan 22 15:16:25 haydn kernel:   Type:
Direct-Access-RBC                  ANSI SCSI revision: 04
Jan 22 15:16:25 haydn kernel: SCSI device sda: 2051211072 4096-byte hdwr
sectors (8401761 MB)
Jan 22 15:16:25 haydn kernel: sda: asking for cache data failed
Jan 22 15:16:25 haydn kernel: sda: assuming drive cache: write through
Jan 22 15:16:25 haydn kernel: SCSI device sda: 390721968 512-byte hdwr
sectors (200050 MB)
Jan 22 15:16:25 haydn kernel: sda: asking for cache data failed
Jan 22 15:16:25 haydn kernel: sda: assuming drive cache: write through
Jan 22 15:16:25 haydn kernel:  sda: sda1
Jan 22 15:16:25 haydn kernel: sd 0:0:0:0: Attached scsi disk sda
Jan 22 15:16:25 haydn kernel: sd 0:0:0:0: Attached scsi generic sg0 type 14


Texas Instruments PCI4451 IEEE-1394 Controller:

Jan 22 15:20:28 haydn kernel: ohci1394: fw-host0: SelfID received, but
NodeID invalid (probably new bus reset occurred): 0000FFC0
Jan 22 15:20:29 haydn kernel: ieee1394: Current remote IRM is not
1394a-2000 compliant, resetting...
Jan 22 15:20:29 haydn kernel: ieee1394: Node removed: ID:BUS[1-00:1023]
GUID[0030e00e82006829]
Jan 22 15:20:29 haydn kernel: ieee1394: Node added: ID:BUS[0-00:1023]
GUID[0030e00e82006829]
Jan 22 15:20:29 haydn kernel: ieee1394: Node changed: 0-00:1023 -> 0-01:1023
Jan 22 15:20:29 haydn kernel: scsi1 : SCSI emulation for IEEE-1394 SBP-2
Devices
Jan 22 15:20:30 haydn kernel: ieee1394: sbp2: Logged into SBP-2 device
Jan 22 15:20:30 haydn kernel: ieee1394: Node 0-00:1023: Max speed [S400]
- Max payload [2048]
Jan 22 15:20:30 haydn kernel:   Vendor: WDC WD20  Model:
00JB-00EVA0       Rev:
Jan 22 15:20:30 haydn kernel:   Type:
Direct-Access-RBC                  ANSI SCSI revision: 04
Jan 22 15:20:30 haydn kernel: SCSI device sda: 390721968 512-byte hdwr
sectors (200050 MB)
Jan 22 15:20:30 haydn kernel: sda: asking for cache data failed
Jan 22 15:20:30 haydn kernel: sda: assuming drive cache: write through
Jan 22 15:20:30 haydn kernel: SCSI device sda: 390721968 512-byte hdwr
sectors (200050 MB)
Jan 22 15:20:30 haydn kernel: sda: got wrong page
Jan 22 15:20:30 haydn kernel: sda: assuming drive cache: write through
Jan 22 15:20:30 haydn kernel:  sda: sda1
Jan 22 15:20:30 haydn kernel: sd 1:0:0:0: Attached scsi disk sda
Jan 22 15:20:30 haydn kernel: sd 1:0:0:0: Attached scsi generic sg0 type 14





