From: =?ISO-8859-1?Q?=22Roland_Pl=FCss=22?= <rptd@gmx.net>
MIME-Version: 1.0
Subject: SBP2 and Yamaha CD-Writer
Message-ID: <19813.1081373048@www14.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  7 14:25:04 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

i try to get a Yamaha CD-Writer to work (i'm not sure what exact model but
it has to be a 8xxx version, a 40x24x12 as far as i remeber).

when i run gscanbus i get first an 'unknown', then the writer checks the cd
and for a short time the '?' changes into a cd-rom symbol and then back to
unknown.

output of gscanbus is (among other):
Tree depth: 2
Error while reading from IEEE1394: : Resource temporarily unavailable
0/0x0000fffff0000400: read failed
0/0x0000fffff0000400: wrong bus info block length
selfIdCount: 2, nodeCount: 2, i: 0, selfids: 1
selfIdCount: 2, nodeCount: 2, i: 1, selfids: 1
Root id: 1

and dmesg gives the following:
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[00a0de0100025ae2]
ohci1394: fw-host0: SelfID received, but NodeID invalid (probably new bus
reset occurred): 0000FFC0
ieee1394: Error parsing configrom for node 0-01:1023
ieee1394: The root node is not cycle master capable; selecting a new root
node and resetting...
ieee1394: Error parsing configrom for node 0-00:1023
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
ieee1394: Node resumed: ID:BUS[0-00:1023]  GUID[00a0de0100025ae2]
scsi2 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
sbp2: probe of 00a0de0100025ae2-0 failed with error -16

i'm not sure what might be the problem. anybody can give me some hints about
how i can track/debug this problem further?

-- 
NEU : GMX Internet.FreeDSL
Ab sofort DSL-Tarif ohne Grundgebühr: http://www.gmx.net/info




