Message-ID: <8499950a0607292058q7cee61f8uf22f0871f313fd61@mail.gmail.com>
Date: Sun, 30 Jul 2006 05:58:24 +0200
From: "Oleg Verych" <olecom@gmail.com>
Subject: [BUG?] ieee1394: sbp2: aborting sbp2 command
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hallo.

Subject: ieee1394: sbp2: aborting sbp2 command
Package: linux-image-2.6.17-1-amd64-k8
Version: 2.6.17-5
Severity: normal

*** Please type your report below this line ***

I've just updated linux-image, but problem may be in hardware
as well. I want help to figure out what it may be. TIA.

I've worked with external hard drive and while deleting a big amount
of data on it, i've got this in logs:
 __
|ieee1394: sbp2: sbp2util_node_write_no_wait failed.
|
|ieee1394: sbp2: aborting sbp2 command
|sd 0:0:0:0:
|        command: Write (10): 2a 00 1a 95 a4 51 00 00 10 00
|ieee1394: sbp2: sbp2util_node_write_no_wait failed.
|
|ieee1394: sbp2: aborting sbp2 command
|sd 0:0:0:0:
|__      command: Write (10): 2a 00 1b f6 87 81 00 00 10 00

I couldn't reproduce that again, however.
Tried to copy and delete same amount of data,
two delayed 'dd </dev/sdaX>/dev/null' X=['', '3'].

-- System Information:
Debian Release: testing/unstable
  APT prefers unstable
  APT policy: (500, 'unstable')
Architecture: amd64 (x86_64)
Shell:  /bin/sh linked to /bin/dash
Kernel: Linux 2.6.17-1-amd64-k8
Locale: LANG=ru_RU.KOI8-R, LC_CTYPE=ru_RU.KOI8-R (charmap=KOI8-R)

-- Device Information(dmesg):

ieee1394: Error parsing configrom for node 0-00:1023
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0090a950000a0955]
scsi0 : SBP-2 IEEE-1394
ieee1394: sbp2: Workarounds for node 0-00:1023: 0x2 (firmware_revision
0x000223, vendor_id 0x0090a9, model_id 0x000000)
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
  Vendor: WD        Model: 2500JB External   Rev: 2.23
  Type:   Direct-Access-RBC                  ANSI SCSI revision: 04
SCSI device sda: 488397168 512-byte hdwr sectors (250059 MB)
sda: Write Protect is off
sda: Mode Sense: 0c 00 00 00
SCSI device sda: drive cache: write back
SCSI device sda: 488397168 512-byte hdwr sectors (250059 MB)
sda: Write Protect is off
sda: Mode Sense: 0c 00 00 00
SCSI device sda: drive cache: write back
  sda: sda1 sda2 sda3
sd 0:0:0:0: Attached scsi disk sda
XFS mounting filesystem sda3

-- 
-o--=O`C
  #oo'L O
<___=E M



