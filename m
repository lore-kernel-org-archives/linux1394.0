Message-ID: <4B0196FD.9040402@s5r6.in-berlin.de>
Date: Mon, 16 Nov 2009 19:16:29 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: FireWire drivers changes in Linux 2.6.32
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

Hi all,

the 7th release candidate (or 6th, depending how you count) of Linux
kernel 2.6.32 has been released last Thursday.  This is only a minor
update for the firewire and ieee1394 kernel subsystems.  Here are the
release notes:

firewire-core, firewire-ohci, raw1394:
  - Fix a few obscure bugs which were unlikely to show up in practice.

firewire-sbp2:
  - Fix potential bugs: login timeout, invalid SCSI status

firedtv:
  - Fix automatic retuning of DVB-C cards after temporary loss of
    antenna signal.
  - Fix I/O to Conditional Access Module.
  - Improve module parameter for runtime debugging.

Enjoy,
-- 
Stefan Richter
-=====-==--= =-== =----
http://arcgraph.de/sr/




