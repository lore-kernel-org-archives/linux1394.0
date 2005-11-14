Message-ID: <43785F19.1050804@users.sourceforge.net>
From: Mike Lewis <michael-lewis@users.sourceforge.net>
Reply-To: michael-lewis@users.sourceforge.net
MIME-Version: 1.0
Subject: Firewire Disk behaviour / Genesys chips
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 14 01:56:01 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Dear All,

Thanks to Stefan Richter for the hint about serialize_io.
I am still using kernel 2.6.13 (SuSE hasn't brought out
2.6.13 yet).

The internal HD is an 80GB Samsung 2.5" disk.
The Firewire disk is a 200GB Samsung 3.5" disk.

Performance figures (copying GB sized files) look like:

1.0 MB/s for FW HD -> FW HD.
9.0 MB/s for FW HD -> Int. HD.
3.3 MB/s for Int. HD -> FW HD.

I find the asymmetry between the last two numbers quite
extraordinary. Is any one else seeing this kind of behaviour?
Further, there seems to be some kind of "bounce" in the speed.
It varies between 10.0 MB and about 3 or 4 MB second. A timout
problem somewhere?
------------------

Two further points:
---

My disk contains an "encrypted partition which I cannot use
(probably because there is some fatal interplay between the
crypto file system and removable devices which may be causing
this problem). I am seeing a permanent loop of:

udevd[9999]: get_netlink_msg: no ACTION in payload found,
              skip event 'mount'
udevd[9999]: get_netlink_msg: no ACTION in payload found,
              skip event 'umount'

which go away when the FW disk is disconnected. Anyone got
a better idea of the source of these messages?
---

On booting up with the disk connected, sometimes the disk
is not seen, even though ohci/sbp2 have been loaded.

Is this a problem in the Firewire stack? Or in SuSE hotplug?

Thanks and kind regards to all from foggy Switzerland, Mike.




