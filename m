From: Ben Collins <bcollins@debian.org>
Subject: Re: Fw: [Bugme-new] [Bug 3225] New: Failure to re-scan SCSI devices after firewire modules loaded, doesn't see firewire disks
Message-ID: <20040816225412.GD12969@phunnypharm.org>
References: <20040816144530.2a79d787.akpm@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20040816144530.2a79d787.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug 16 17:33:19 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Aug 16, 2004 at 02:45:30PM -0700, Andrew Morton wrote:
> 
> 
> Begin forwarded message:
> 
> Date: Mon, 16 Aug 2004 14:42:19 -0700
> From: bugme-daemon@osdl.org
> To: bugme-new@lists.osdl.org
> Subject: [Bugme-new] [Bug 3225] New: Failure to re-scan SCSI devices after firewire modules loaded, doesn't see firewire disks

The device layer should handle all of this. If it isn't, then that's a
failing somewhere outside of ieee1394. sbp2 calls scsi_add_device(or
something similar), and the scsi layer should act accordingly.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



