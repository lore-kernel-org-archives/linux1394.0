Message-Id: <200303222107.h2ML7odk029099@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: sbp2 inquiry hack; nodemgr oopses with DViCO Momobay
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar 22 13:09:03 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

There are some SBP-2 devices that require a special treatment
regarding SCSI inquiry commands. Among them is the DViCO Momobay
CX-1 2.5" hdd enclosure.

There is now a newer model, the CX-2 (same nice thin shell, but
now with USB 2.0 instead of USB 1.1, and a revised link layer
chip). This model works well both with or without the inquiry
hack. The sbp2 driver cannot distinguish between the different CX
models because it reads 'sbp2_firmware_revision = 2800' from both
the models, i.e. sbp2 switches the inquiry hack on for the CX-2
model as well.

As Olaf Hering and I reported earlier, the CX-1 tends to provoke
oopses in the nodemgr (here: nodemgr_node_probe_cleanup(),
especially if I use ohci1394_cb.o instead of ohci1394.o). The
CX-2 does not, as far as I can tell from the tests I made today
with both CX models.

I still wonder what is special about the CX-1 that breaks the
nodemgr. (IOW, the CX-1 reveals a nodemgr bug --- I won't dare to
say the CX-1 firmware was bugfree, but a node with buggy firmware
should not crash the kernel.) BTW, early MacOS X revisions had
difficulties with the CX-1 too IIRC.

Here are the /proc entries of the 2.4-branch drivers:

Node[00:1023]  GUID[0001041020003e16]:
  Vendor ID: ` DViCO  ' [0x000104]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0)
    LSPD(2) MAX_REC(2048) CYC_CLK_ACC(255)
  Unit Directory 0:
    Vendor/Model ID:  DViCO   [000104] / MOMOBAY CX-2  [000000]
    Software Specifier ID: 00609e
    Software Version: 010483
    Driver: SBP2 Driver
    Length (in quads): 7
[...]
Node[03:1023]  GUID[0001041010004beb]:
  Vendor ID: `"DViCO" ' [0x000104]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0)
    LSPD(2) MAX_REC(2048) CYC_CLK_ACC(255)
  Unit Directory 0:
    Vendor/Model ID: "DViCO"  [000104] / MOMOBAY CX-1 [001010]
    Software Specifier ID: 00609e
    Software Version: 010483
    Driver: SBP2 Driver
    Length (in quads): 7


Is there perhaps just someting like a format string bug that is
triggered by the '"' quote characters in the vendor string?  :-)
-- 
Stefan Richter
-=====-=--== --== =-==-
http://arcgraph.de/sr/




