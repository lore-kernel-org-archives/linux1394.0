Message-ID: <4DAC2286.4080200@vdsvossk.de>
Date: Mon, 18 Apr 2011 13:37:42 +0200
From: Thorsten Lingk <TLingk@vdsvossk.de>
MIME-Version: 1.0
Subject: Firewire hard disk offlines unexpectedly
Reply-To: TLingk@vdsvossk.de
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

The following problem has been found on OpenSuse 11.4. It has been
originally posted on
https://bugzilla.novell.com/show_bug.cgi?id=682779

I have a Western Digital WDH1Q10000E MyBook Studio eSATA/USB/FireW harddisk
connected to my machine using the drive's IEEE 1394b port and a IEEE1394b
firewire adapter. The disk is of 1TB size and there is one ext3 partition on
it.

I put the drive into /etc/fstab, so it gets mounted automatically on
boot which
in principle seems to work. But if I open KDE's System Workspace, the whole
machine locks up. Only a hard reset recovers from this state. After
reboot, I
found some spurious messages in the kernel log, saying, that some
sectors could
not be read.

I supposed a corrupted file system causing this error, so I removed the
fstab
entry, and rebooted so the disk remains unmounted. Then I executed e2fsck on
the first partition of the drive to check it for errors. After a while,
e2fsck
aborted with an error. I realized, that the disk was not accessible any
more at
all. The device node /dev/sdh was still present and also KDE did not
detect a
drive removal. Nevertheless, all accesses to the drive fail. I tried fdisk
/dev/sdh, but fdisk exits with an error. Switching the drive off and on
again
does not change anything. Only rebooting the whole system makes it
accessible
again.

I found some error messages in the kernel log, saying that the drive
offlined:

Mar 25 19:03:43 linux-lpy0 kernel: [   73.459493] firewire_core: phy
config: card 1, new root=ffc1, gap_count=5
Mar 25 19:03:43 linux-lpy0 kernel: [   73.644145] firewire_core: phy
config: card 1, new root=ffc1, gap_count=5
Mar 25 19:03:43 linux-lpy0 kernel: [   74.026033] scsi12 : SBP-2 IEEE-1394
Mar 25 19:03:43 linux-lpy0 kernel: [   74.033217] scsi13 : SBP-2 IEEE-1394
Mar 25 19:03:43 linux-lpy0 kernel: [   74.033320] firewire_core: created
device fw3: GUID xxxxxxxxxxxxxxxx, S800
Mar 25 19:03:44 linux-lpy0 kernel: [   74.895865] firewire_sbp2: fw3.0:
logged in to LUN 0000 (0 retries)
Mar 25 19:03:44 linux-lpy0 kernel: [   74.913279] scsi 12:0:0:0:
Direct-Access     WD       My Book          1028 PQ: 0 ANSI: 4
Mar 25 19:03:44 linux-lpy0 kernel: [   74.913515] sd 12:0:0:0: Attached
scsi generic sg9 type 0
Mar 25 19:03:44 linux-lpy0 kernel: [   74.919440] sd 12:0:0:0: [sdh]
1953525168 512-byte logical blocks: (1.00 TB/931 GiB)
Mar 25 19:03:44 linux-lpy0 kernel: [   74.923583] sd 12:0:0:0: [sdh]
Write Protect is off
Mar 25 19:03:44 linux-lpy0 kernel: [   74.923589] sd 12:0:0:0: [sdh]
Mode Sense: 10 00 00 00
Mar 25 19:03:44 linux-lpy0 kernel: [   74.925971] sd 12:0:0:0: [sdh]
Cache data unavailable
Mar 25 19:03:44 linux-lpy0 kernel: [   74.925976] sd 12:0:0:0: [sdh]
Assuming drive cache: write through
Mar 25 19:03:44 linux-lpy0 kernel: [   74.936886] sd 12:0:0:0: [sdh]
Cache data unavailable
Mar 25 19:03:44 linux-lpy0 kernel: [   74.936891] sd 12:0:0:0: [sdh]
Assuming drive cache: write through
Mar 25 19:03:44 linux-lpy0 kernel: [   74.957246]  sdh: sdh1
Mar 25 19:03:44 linux-lpy0 kernel: [   74.990225] sd 12:0:0:0: [sdh]
Cache data unavailable
Mar 25 19:03:44 linux-lpy0 kernel: [   74.990230] sd 12:0:0:0: [sdh]
Assuming drive cache: write through
Mar 25 19:03:44 linux-lpy0 kernel: [   74.990233] sd 12:0:0:0: [sdh]
Attached SCSI disk
Mar 25 19:03:45 linux-lpy0 kernel: [   75.954824] firewire_core:
Unsolicited response (source ffc0, tlabel 2c)
Mar 25 19:03:47 linux-lpy0 kernel: [   77.353797] firewire_sbp2: fw3.1:
logged in to LUN 0001 (0 retries)
Mar 25 19:03:47 linux-lpy0 kernel: [   77.493166] scsi 13:0:0:1:
Enclosure         WD       My Book Device        PQ: 0 ANSI: 4
Mar 25 19:03:47 linux-lpy0 kernel: [   77.493362] scsi 13:0:0:1:
Attached scsi generic sg10 type 13
Mar 25 19:03:47 linux-lpy0 kernel: [   77.531320] ses 13:0:0:1: Attached
Enclosure device
Mar 25 19:03:57 linux-lpy0 kernel: [   88.037624]
[drm:radeon_dvi_detect] *ERROR* DVI-I-1: probed a monitor but no|invalid
EDID
Mar 25 19:07:03 linux-lpy0 kernel: [  273.663097]
[drm:radeon_dvi_detect] *ERROR* DVI-I-1: probed a monitor but no|invalid
EDID
Mar 25 19:10:08 linux-lpy0 kernel: [  458.426779] show_signal_msg: 45
callbacks suppressed
Mar 25 19:10:08 linux-lpy0 kernel: [  458.426784] packagekitd[6771]:
segfault at 7f6f1b664a08 ip 00007f6f231ca5ea sp 00007f6f1e9aaa50 error 4
in libzypp.so.810.2.1[7f6f22dd7000+4ca000]
Mar 25 19:12:14 linux-lpy0 kernel: [  584.135630]
[drm:radeon_dvi_detect] *ERROR* DVI-I-1: probed a monitor but no|invalid
EDID
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.712069] firewire_sbp2: fw3.0:
sbp2_scsi_abort
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.740371] sd 12:0:0:0: Device
offlined - not ready after error recovery
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.740392] sd 12:0:0:0: [sdh]
Unhandled error code
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.740394] sd 12:0:0:0: [sdh]
Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.740397] sd 12:0:0:0: [sdh]
CDB: Read(10): 28 00 64 e0 06 0f 00 01 00 00
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.740405] end_request: I/O
error, dev sdh, sector 1692403215
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.740409] Buffer I/O error on
device sdh1, logical block 846201576
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.740413] Buffer I/O error on
device sdh1, logical block 846201577
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.740415] Buffer I/O error on
device sdh1, logical block 846201578
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.740418] Buffer I/O error on
device sdh1, logical block 846201579
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.740452] Buffer I/O error on
device sdh1, logical block 846201580
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.740455] Buffer I/O error on
device sdh1, logical block 846201581
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.740457] Buffer I/O error on
device sdh1, logical block 846201582
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.740460] Buffer I/O error on
device sdh1, logical block 846201583
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.740463] Buffer I/O error on
device sdh1, logical block 846201584
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.740517] sd 12:0:0:0: rejecting
I/O to offline device
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.740526] sd 12:0:0:0: rejecting
I/O to offline device
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.740547] sd 12:0:0:0: [sdh]
Unhandled error code
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.740549] sd 12:0:0:0: [sdh]
Result: hostbyte=DID_NO_CONNECT driverbyte=DRIVER_OK
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.740552] sd 12:0:0:0: [sdh]
CDB: Read(10): 28 00 64 e0 07 0f 00 01 00 00
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.740558] end_request: I/O
error, dev sdh, sector 1692403471
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.740639] sd 12:0:0:0: rejecting
I/O to offline device
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.778107] sd 12:0:0:0: rejecting
I/O to offline device
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.778165] sd 12:0:0:0: rejecting
I/O to offline device
Mar 25 19:19:55 linux-lpy0 kernel: [ 1045.778234] sd 12:0:0:0: rejecting
I/O to offline device


I didn't see this behaviour on OpenSuse 11.0 so I'm rather sure that this is
not caused by a hardware defect.

Reproducible: Always

Steps to Reproduce:
1. Connect IEEE1394b disk to machine
2. Execute e2fsck to the first ext3 partition

Actual Results:
e2fsck aborts with an error message, the drive is not accessible any more

Expected Results:
e2fsck should complete successfully and the disk should remain accessible



