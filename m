Subject: Regressions from 2.6.0-test9 to 2.6.0 in sbp2.
From: Matt Wright <matt@consultmatt.co.uk>
Message-Id: <1072484581.9983.4.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 26 16:27:00 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I've noticed some regressions in functionality from 2.6.0-test9 to
2.6.0. I was running my laptop on 2.6.0-test9 with Redhat 9 for months
with two Oxford Semi boxes (one OXFW911 and one OXFW900). Both could
freely be turned on one after another (following chain direction of
course) and everything would be fine and dandy.

In 2.6.0 both drives only work if _BOTH_ units are on at boot and if
either or both is disconnected and reconnected during runtime it will
not become usable without:

rmmod sbp2
<long bus reset using 1394controller>
modprobe sbp2

If it survives that trick then both drives are once again usable. I've
managed to ge it to work by using the 2.6.0-test9 drivers and altered
the one line that used scsi_find_device to the same line as in the 2.6.0
sbp2.c.

Anyone any ideas? I can't get logs without reverting to old drivers so
can someone tell me what they need before I go looking.

Matt




