From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Linux-Firewire based IDE Raid System
Message-ID: <20030527225824.A22659@morpheus>
References: <620C4224-8FF0-11D7-A050-003065E56E7E@deltaprime.com> <m3n0h8hxoc.fsf@lugabout.jhcloos.org>
Mime-Version: 1.0
In-Reply-To: <m3n0h8hxoc.fsf@lugabout.jhcloos.org>; from cloos@jhcloos.com on Tue, May 27, 2003 at 05:44:35PM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May 27 19:59:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "James H. Cloos Jr." <cloos@jhcloos.com>
Cc: Laszlo Kiss <lkiss@deltaprime.com>, linux1394-devel@lists.sourceforge.net

* James H. Cloos Jr. (cloos@jhcloos.com) wrote:
> But it is a good idea to ensure that the kernel does not bother to
> look for partitions on the array.  You may need to modify the code
> that searches for partitions on disks to ignore the scsi/raid
> controler.

I think the easiest way to do it would be to designate a single file
to serve as the fake SBP-2 device. This way you could use either a
file inside another filesystem, or a raw block device - whether it be
a disk, an md array, or whatever. With a block device you could
operate it in direct mode (O_DIRECT) to skip the kernel cache and
ensure synchronous operations. Sector alignment won't be a problem
because the incoming SCSI requests should already be aligned (I
think).

This would work both in user-space and the kernel.

Regards,
Dan



