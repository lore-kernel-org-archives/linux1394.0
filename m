From: Olaf Hering <olh@suse.de>
Subject: Re: sbp2util_allocate_write_request_packet errors in 2.4.20pre11
Message-ID: <20021102151422.A27697@suse.de>
References: <20021101192911.A24592@suse.de> <20021101203239.GK1521@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20021101203239.GK1521@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov  2 06:19:30 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

begin  On Fri, Nov 01, Ben Collins wrote:

> On Fri, Nov 01, 2002 at 07:29:11PM +0100, Olaf Hering wrote:
> > Any ideas what that means?
> 
> Probably a bug that has been fixed, but Marcelo dropped my current patch
> till 2.4.21-pre
> 
> You can get the latest source at www.linux1394.org

I have tried that, but still warnings:

ohci1394: $Rev$ Ben Collins <bcollins@debian.org>
ohci1394_0: Unexpected PCI resource length of 1000!
ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[40]  MMIO=[f5000000-f50007ff]  Max Packet=[2048]
ieee1394: Node added: ID:BUS[00:1023]  GUID[00000000100036e0]  [Unknown] ("DViCO" )
ieee1394: Host added: ID:BUS[01:1023]  GUID[00000000fe8574cc]  [Unknown] (Linux OHCI-1394)
ieee1394: sbp2: Node 00:1023: Using 36byte inquiry workaround
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node[00:1023]: Max speed [S400] - Max payload [2048]
scsi0 : IEEE-1394 SBP-2 protocol driver (host: ohci1394)
$Rev$ James Goodwin <jamesg@filanet.com>
SBP-2 module load options:
- Max speed supported: S400
- Max sectors per I/O supported: 255
- Serialized I/O (debug): no
- Exclusive login: yes
  Vendor: "DViCO"   Model: MOMOBAY CX-1      Rev: REV2
  Type:   Direct-Access                      ANSI SCSI revision: 02
Attached scsi disk sda at scsi0, channel 0, id 0, lun 0
SCSI device sda: 58605120 512-byte hdwr sectors (30006 MB)
 sda: [mac] sda1 sda2 sda3 sda4 sda5
ieee1394: sbp2: aborting sbp2 command
Read (10) 00 00 78 00 40 00 00 08 00
ieee1394: sbp2: aborting sbp2 command
Read (10) 00 01 dc 00 c8 00 00 08 00
ide_pmac: Set PIO timing for mode 4, reg: 0x1090014a
ieee1394: sbp2: Logged out of SBP-2 device
scsi : 0 hosts left.
ieee1394: Device removed: Node[00:1023]  GUID[00000000100036e0]  ["DViCO" ]
ieee1394: Host removed: Node[01:1023]  GUID[00000000fe8574cc]  [Linux OHCI-1394]


This happend after a fresh boot, while extracting the
linux-2.4.19.tar.bz2 on the FW drive. The ibook has 640mb ram, so
everything should fit in the cache, maybe a read failure?


Gruss Olaf

-- 
 $ man Notes

BUGS
       You need http://www.sauerstoff-laden.de/ soon...



