Message-ID: <AD3AFCD57EBBD411B23D0008C791789C0FE53346@elmer.westbrook.idexx.com>
From: "Beaulieu, David" <david-beaulieu@idexx.com>
Subject: RE: RH8 1394 Driver Question
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 06:25:01 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Matt Pujol' <mattp@lsil.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

> Has anybody tried the RH8 stock 1394 drivers yet?
I couldn't get mine working.  It would detect and init my OHCI card
OK but, I couldn't see any devices on the bus.  I ended up rebuilding
the kernel using 2.4.19 source and compiling the 1394 drivers in.
Works fine now.

Dave



