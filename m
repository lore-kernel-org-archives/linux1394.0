Subject: Re: Linux-Firewire based IDE Raid System
References: <620C4224-8FF0-11D7-A050-003065E56E7E@deltaprime.com>
From: "James H. Cloos Jr." <cloos@jhcloos.com>
In-Reply-To: <620C4224-8FF0-11D7-A050-003065E56E7E@deltaprime.com>
Message-ID: <m3n0h8hxoc.fsf@lugabout.jhcloos.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May 27 14:46:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Laszlo Kiss <lkiss@deltaprime.com>
Cc: linux1394-devel@lists.sourceforge.net

A couple of points:

Usermode code to translate between raw1394 and a scsi block device
might just as fast as kernel code, and would tend to be easier to
write, debug and otherwise maintain.

Whether userspace or kernelspace is a better point for the scsi
device to sbp2 translation, it doesn't matter that userspace can
see the main block device for each raid array (or each disk in
JBOD mode).  But it is a good idea to ensure that the kernel does
not bother to look for partitions on the array.  You may need to
modify the code that searches for partitions on disks to ignore
the scsi/raid controler.  Or there may already be a boot command
line option for that.

Andre Hedrick <andre@linux-ide.org> has written something very much
like what you want, except that it is an iscsi target rather than a
1394 device.  He may have some tips.  His code, though, is not yet
available GPL.  (His biz model is commercial licencing until
development costs are recovered and then release under an open source
licence.)

-JimC




