From: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Subject: HDD not detected in kernel >=2.6.4
MIME-Version: 1.0
Message-Id: <200406012325.27531.Andreas.Klauer@metamorpher.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun  1 14:26:06 2004
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I have an Oxford911 enclosure which holds two devices, 
one HDD and one DVD recorder, as Master/Slave pair on
a single IDE cable. In 2.6.2 and 2.6.3 both work fine.

However, in Linux 2.6.4 and up to 2.6.7-r2 (most recent
SVN version of Linux1394 drivers), the HDD is no longer
detected. The DVD recorder still works, though.

The enclosure is connected to my Audigy Player card (OHCI).
I collected dmesg output from 2.6.3, 2.6.5 and 2.6.7-rc2
with verbose debug messages, you can get it here:

  http://www.metamorpher.de/files/ieee1394-dmesg.tar.bz2

I filed a bug about this in April with some additional info 
(http://sourceforge.net/tracker/index.php?func=detail&aid=938525&group_id=2252&atid=102252),
but since there seems to be near-zero activity on this
bugtracker I thought I'd try my luck on this mailing list.

The same situation is in 2.4 series of the kernel; in 2.4.20
both devices are detected fine, in 2.4.24 they are not.

I'd be really happy if someone could find the time to look into
this; so far I was unable to locate the problem by myself.
If you need further information / more debug messages / patch testers,
I'd be more than willing to provide it.

TIA
Andreas



