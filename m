From: Stephane LOEUILLET <news@gmane.org>
Subject: DViCO Momobay FX-2 under 2.4.22/NForce2. What did i miss ?
Message-ID: <pan.2003.08.31.14.43.43.380259@gmane.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug 31 08:00:06 2003
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

hi,

i have problems with harddrive hotplugging with this configuration.
Full report with /dev, /proc, logs output, uname and so on are available
online there : http://www.leroutier.net/DViCO_MomoBay_FX2.html

using ./rescan-scsi...sh did only discover the SBP2 interface, but did not
register the "SCSI drives" (/dev/sd*)

So, what did i miss ? Am i victim of the 36 byte compat problem i saw in
sbp2.c source ? (CX-1 workaround)

++

Stephane LOEUILLET





