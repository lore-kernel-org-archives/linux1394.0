From: Ben Collins <bcollins@debian.org>
Subject: Re: OHCI 1394 module usage count
Message-ID: <20030910122849.GI946@phunnypharm.org>
References: <Pine.A41.4.56.0309100951010.25310@os.inf.tu-dresden.de> <20030910082141.GA26408@localhost> <Pine.A41.4.56.0309101045400.41614@os.inf.tu-dresden.de> <20030910112859.GC946@phunnypharm.org> <Pine.A41.4.56.0309101433480.41614@os.inf.tu-dresden.de>
Mime-Version: 1.0
In-Reply-To: <Pine.A41.4.56.0309101433480.41614@os.inf.tu-dresden.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 10 05:57:58 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jork <jork-linux1394-devel@os.inf.tu-dresden.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Sep 10, 2003 at 02:36:26PM +0200, Jork wrote:
> Ben,
> 
> > You can also unplug the disk from the ieee1394 bus, having the same
> > affect.
> 
> I am not familar with the internal architecture of the 1394 stack, so I
> don't know how device disconnects are handled from the respect of the host
> controller driver. What I expect to get at the user level are I/O errors
> and the possibility to unmount the device.
> 
> > How does it crash the machine? It shouldn't.
> 
> Agree. But unplugging the device and freeing some kernel module while
> references to it exist in the kernel are two different things.

There are no references to the ohci1394 module from sbp2. The fact that
sbp2 is using a device attached to ohci1394 means nothing. Forcing the
ohci1394 module to not be able to unload just because there is a
reference count from the scsi layer is not a very good idea. It forces
all kinds of other issues, like making the ieee1394 stack too aware of
other parts of the kernel.

Fact is that there are a million ways to force the same problem you are
seeing, and that's the nature of a hotplug system. What we need to do is
figure out where this causes a problem. The scsi layer is not responding
properly (and like I said, in 2.4.x, I don't expect it ever will, so
this may be moot).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



