From: Ben Collins <bcollins@debian.org>
Subject: Re: OHCI 1394 module usage count
Message-ID: <20030910122038.GH946@phunnypharm.org>
References: <Pine.A41.4.56.0309100951010.25310@os.inf.tu-dresden.de> <20030910082141.GA26408@localhost> <Pine.A41.4.56.0309101045400.41614@os.inf.tu-dresden.de> <20030910091809.GB26408@localhost> <Pine.A41.4.56.0309101430270.41614@os.inf.tu-dresden.de>
Mime-Version: 1.0
In-Reply-To: <Pine.A41.4.56.0309101430270.41614@os.inf.tu-dresden.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 10 05:54:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jork <jork-linux1394-devel@os.inf.tu-dresden.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Sep 10, 2003 at 02:33:22PM +0200, Jork wrote:
> Arne,
> 
> > No, you can?t. Let us take ieee1394 and sbp2 as an example.
> 
> Right, there the usage count/used by is handled correctly. But I can
> remove the ohci 1394 module. And the machine hangs after a couple of time.
> 
> > If you can remove one driver while another driver relies on it, it is
> > the bug of the referencing driver.
> 
> So its a bug in the ieee1394 base driver then?

No. I bet it is a problem in the scsi layer though. 2.4.x isn't very
hotplug friendly, especially in the scsi layer.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



