From: Ben Collins <bcollins@debian.org>
Subject: Re: Linux-Firewire based IDE Raid System
Message-ID: <20030527230348.GK4123@phunnypharm.org>
References: <620C4224-8FF0-11D7-A050-003065E56E7E@deltaprime.com> <m3n0h8hxoc.fsf@lugabout.jhcloos.org>
Mime-Version: 1.0
In-Reply-To: <m3n0h8hxoc.fsf@lugabout.jhcloos.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May 27 16:57:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "James H. Cloos Jr." <cloos@jhcloos.com>
Cc: Laszlo Kiss <lkiss@deltaprime.com>, linux1394-devel@lists.sourceforge.net

On Tue, May 27, 2003 at 05:44:35PM -0400, James H. Cloos Jr. wrote:
> A couple of points:
> 
> Usermode code to translate between raw1394 and a scsi block device
> might just as fast as kernel code, and would tend to be easier to
> write, debug and otherwise maintain.

Also the plus side to userspace is you can use files for "disks",
similar to loop devices.


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



