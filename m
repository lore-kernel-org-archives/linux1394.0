Subject: SBP-2 device stopped working after 2.6.0-test1
From: Jurgen Kramer <gtm.kramer@inter.nl.net>
Message-Id: <1073749526.9018.10.camel@paragon.slim>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 10 07:44:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

After various intensive tests I found out that one of
my external enclosures stopped working after 2.6.0-test1. With 2.4
it still works. With 2.6.0-test1 the mentioned enclosure is (barely)
recognized (irrelevant lines removed):

Jan 10 12:03:46 paragon kernel: scsi0 : SCSI emulation for IEEE-1394
SBP-2 Devices
Jan 10 12:03:55 paragon kernel: ieee1394: sbp2: Error logging into SBP-2
device - login timed-out
Jan 10 12:03:57 paragon login(pam_unix)[3571]: session opened for user
root by LOGIN(uid=0)
Jan 10 12:04:15 paragon kernel: ieee1394: sbp2: Error logging into SBP-2
device - login timed-out
Jan 10 12:04:35 paragon kernel: ieee1394: sbp2: Error logging into SBP-2
device - login timed-out
Jan 10 12:04:35 paragon devlabel: devlabel service started/restarted
Jan 10 12:04:55 paragon kernel: ieee1394: sbp2: Error logging into SBP-2
device - login timed-out
Jan 10 12:04:55 paragon kernel: ieee1394: sbp2: Logged into SBP-2 device
Jan 10 12:04:55 paragon kernel: ieee1394: sbp2: Node[01:1023]: Max speed
[S400] - Max payload [2048]
Jan 10 12:04:55 paragon kernel:   Vendor: PLEXTOR   Model: CD-R  
PX-W2410A  Rev: 1.04
Jan 10 12:04:55 paragon kernel:   Type:  
CD-ROM                             ANSI SCSI revision: 02
Jan 10 12:04:55 paragon scsi.agent[4330]: cdrom at
/devices/legacy/host0/0:0:0:0
Jan 10 12:04:55 paragon kernel: sr0: scsi-1 drive
Jan 10 12:04:55 paragon kernel: Uniform CD-ROM driver Revision: 3.12
Jan 10 12:04:55 paragon kernel: ieee1394: sbp2: Logged into SBP-2 device
Jan 10 12:04:55 paragon kernel: ieee1394: sbp2: Node[00:1023]: Max speed
[S400] - Max payload [2048]
Jan 10 12:04:55 paragon kernel:   Vendor: IomintSA  Model:
MCE3130AP-MO1300  Rev: 0011
Jan 10 12:04:55 paragon kernel:   Type:   Optical
Device                     ANSI SCSI revision: 02
Jan 10 12:04:55 paragon scsi.agent[4355]: how to add device type= at
/devices/legacy/host0/0:0:1:0 ??

Kernel newer than 2.6.0-test1 can no longer logging to the CD-RW drive.
Any ideas where to look for the origin of this problem? nodemgr stuff?
I'll keep digging myself but any help would really be appreciated!

Jurgen
 




