Subject: sbp2 multi-lun and software_version check for hotplug
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1048190375.16849.75.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 20 12:01:37 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I checked into the linux-2.4 branch some improvements. I added support
for parsing config ROM logical unit directories to nodemgr. This results
in hotplug associating sbp2 with each logical unit. Then, I changed sbp2
to do the right thing when notified with either the unit directory or
the logical unit directory. As a result, the Powerfile C200 DVD changer
is now working:

cat /proc/scsi/scsi
Attached devices:
Host: scsi0 Channel: 00 Id: 00 Lun: 00
  Vendor: TOSHIBA  Model: DVD-ROM SD-M1212 Rev: 1034
  Type:   CD-ROM                           ANSI SCSI revision: 02
Host: scsi0 Channel: 00 Id: 01 Lun: 00
  Vendor: TOSHIBA  Model: DVD-ROM SD-M1212 Rev: 1034
  Type:   CD-ROM                           ANSI SCSI revision: 02
Host: scsi0 Channel: 00 Id: 02 Lun: 00
  Vendor: Escient  Model: Powerfile C200   Rev: 079
  Type:   Medium Changer                   ANSI SCSI revision: 03

I can use the mtx utility against the Changer unit to load and unload. I
have been able to play some DVD-Videos as well from the drives.

I changed the way hotplug/nodemgr checks the configROM Software Version
value so that it does bitwise comparison instead of equality. This works
correctly with Digital Cameras whose SW_Version is 0x100, 0x101, or
0x102.

I had also been working on changing nodemgr to correctly manage multiple
protocol drivers per unit directory, but something became unstable
either in my changes or other recent changes. Consequently, it is not
included at this time. The changes that were committed were tested with
my personal last known stable revision (810). 





