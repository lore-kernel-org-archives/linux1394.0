Message-Id: <200308311954.h7VJsrha018826@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: DViCO Momobay FX-2 under 2.4.22/NForce2. What did i miss ?
In-Reply-To: <pan.2003.08.31.14.43.43.380259@gmane.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug 31 12:56:02 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: news@gmane.org
Cc: linux1394-devel@lists.sourceforge.net

On 31 Aug, Stephane LOEUILLET wrote:
> using ./rescan-scsi...sh did only discover the SBP2 interface, but did not
> register the "SCSI drives" (/dev/sd*)

This is a quote from your web site:

| /proc/scsi/sbp2_0/0 content
| 
| Host scsi0             : SBP-2 IEEE-1394 (ohci1394)
|  
| Module options         :
|   max_speed            : S800
|   max_sectors          : 255
|   serialize_io         : no
|   exclusive_login      : yes
|  
| Attached devices       :
|   [Channel: 00, Id: 00, Lun: 00]  Direct-Access      DViCO   MOMOBAY FX-2
| 
| /proc/scsi/scsi content
| 
| Attached devices:
| Host: scsi0 Channel: 00 Id: 00 Lun: 00
|   Vendor:  DViCO   Model: MOMOBAY FX-2     Rev: REV1
|   Type:   Direct-Access                    ANSI SCSI revision: 02

This means, the drive is correctly recognized as a "SCSI" harddisk
(a direct-access device). If /dev/sda does not exist, try
/dev/scsi/host0/bus0/target0/lun0/disc for the direct-access device
and /dev/scsi/host0/bus0/target0/lun0/part1 for the first partition.
If this works but you are missing /dev/sd*, then you have devfs
without a devfsd configured for legacy device-naming.
-- 
Stefan Richter
-=====-=--== =--- =====
http://arcgraph.de/sr/




