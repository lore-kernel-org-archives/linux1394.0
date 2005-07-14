Message-ID: <42D6E1F3.1090100@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: sbp2_remove() logs out before scsi lets go of the host
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 14 15:11:02 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

sbp2_remove() is for example called when you run
# echo 1 > /sys/bus/ieee1394/devices/$GUID-$UD/ignore_driver

sbp2_remove() then logs out of the device first, then removes
the scsi host. At least in case of harddisks, scsi tries to send
some commands to the device before it lets go of the device and
host. This leads to the scsi error handler repeatedly retrying to
abort commands, unjam the host, and resend commands.

Would it be possible to first remove the scsi host, then log out
of the device? Seems more sensible to me. If that is not possible
for whatever reason, we should at least modify the scsi error
handler so that it does not retry endlessly after logout.
-- 
Stefan Richter
-=====-=-=-= -=== -===-
http://arcgraph.de/sr/



