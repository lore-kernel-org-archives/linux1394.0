From: Ben Collins <bcollins@debian.org>
Subject: Re: OHCI 1394 module usage count
Message-ID: <20030910112859.GC946@phunnypharm.org>
References: <Pine.A41.4.56.0309100951010.25310@os.inf.tu-dresden.de> <20030910082141.GA26408@localhost> <Pine.A41.4.56.0309101045400.41614@os.inf.tu-dresden.de>
Mime-Version: 1.0
In-Reply-To: <Pine.A41.4.56.0309101045400.41614@os.inf.tu-dresden.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 10 04:54:41 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: jork-linux1394-devel@os.inf.tu-dresden.de
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Sep 10, 2003 at 10:50:10AM +0200, jork-linux1394-devel@os.inf.tu-dresden.de wrote:
> Arne,
> 
> > > I am using the ohci 1394 module in Linux 2.4.22 together with an external
> > > firewire IDE disk. Upon mounting the device, the usage count of the module
> > > is not increased (in contrast to the sbp2 block device module). Is this
> > > really the intended behaviour?
> >
> > The usage count is ok, because it only counts the number of open() calls
> > to the driver. As ohci1394 is not controlled by an application, there is
> > no open() call to this driver and therefore the reference count is not
> > increased.
> 
> Well, then there is a problem to the whole usage system: ohci is "used",
> when the device is mounted, hence its usage count should (however) be
> increased. Currently, I can remove the module while the device is mounted,
> with the result one would expect --- crashing the machine sooner or later.

You can also unplug the disk from the ieee1394 bus, having the same
affect.

How does it crash the machine? It shouldn't.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



