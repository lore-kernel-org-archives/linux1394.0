Subject: sysfs/udev support added for raw1394, dv1394 and video1394
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1102564957.6323.7.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec  8 20:09:05 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user <linux1394-user@lists.sourceforge.net>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I checked mods into linux1394 subversion that lets you use a udev rule
to create /dev/raw1394, /dev/dv1394/X, and /dev/video1394/X.

Create the udev rules as:
KERNEL="raw1394", NAME="%k"
KERNEL="dv1394*", NAME="dv1394/%n"
KERNEL="video1394*", NAME="video1394/%n"

And in the udev permissions file add something like:
raw1394:root:users:0660
dv1394/*:root:users:0660
video1394/*:root:users:0660

The sysfs path that lets this happen is /sys/class/ieee1394_protocol/.
Our hope is that this will be available in kernel 2.6.10. Be happy!
+-DRD-+





