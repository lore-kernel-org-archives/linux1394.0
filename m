Message-ID: <30344.216.47.222.50.1080670862.squirrel@www.microplexus.net>
Subject: LaCie 200gb, Fedora Core 1 -- non-standard ROM format (0 quads), cannot parse
From: "William D. Ezell" <William.Ezell@microplexus.net>
Reply-To: William.Ezell@microplexus.net
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 30 10:22:43 2004
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

All -

I am wrestling with getting my new LaCie 200gb FireWire drive to work
under Fedora Core 1.  I successfully used a LaCie 120gb on my older
notebook under RH 7.3 so I naivly expected no problems with this
configuration.  I'm confident that I've got all the requisite support
modules loaded ( ieee1394, ohci1394, sbp2, scsi_mod, sd_mod, sr_mod )
_and_ I can see the device chime in via dmesg as follows:

ieee1394: Node removed: ID:BUS[1-00:1023]  GUID[00d04b3c0602ff4e]
ieee1394: sbp2: Logged out of SBP-2 device
ieee1394: ConfigROM quadlet transaction error for node 1-01:1023
ieee1394: The root node is not cycle master capable; selecting a new root
node and resetting...
ieee1394: ConfigROM quadlet transaction error for node 1-00:1023
ieee1394: Node changed: 1-00:1023 -> 1-01:1023
ieee1394: Node changed: 1-01:1023 -> 1-00:1023
ieee1394: Node 1-00:1023 has non-standard ROM format (0 quads), cannot parse
ieee1394: Node changed: 1-00:1023 -> 1-01:1023

Google has returned several hits on the "has non-standard ROM format (0
quads), cannot parse" topic but I've seen no solution yet.  Can anyone
advise as to how to get this device recognized as a SCSI storage media?

Advice appreciated,
Bill


----------------------------------------------------
Help fight Spam/UCE
visit http://www.cauce.org








