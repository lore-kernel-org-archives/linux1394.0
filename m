From: Ben Collins <bcollins@debian.org>
Subject: Re: Kernel panic with 2.6.4 and 2.6.5, but not with 2.6.3 using ieee harddrive
Message-ID: <20040413203308.GN1947@phunnypharm.org>
References: <20040413202131.GA3131@brutus.hitnet.rwth-aachen.de>
Mime-Version: 1.0
In-Reply-To: <20040413202131.GA3131@brutus.hitnet.rwth-aachen.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 13 13:56:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Thomas Deselaers <thomas@deselaers.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Apr 13, 2004 at 10:21:31PM +0200, Thomas Deselaers wrote:
> Hello,
> 
> Using an ieee harddrive with 2.6.5 (and 2.6.4) results in a kernel panic
> when writing some MB to the drive.
> 
> Here an excerpt from /var/log/messages when pluggin in the drive:
> 
> Apr 13 22:10:33 brutus kernel: scsi2 : SCSI emulation for IEEE-1394 SBP-2 Devices
> Apr 13 22:10:34 brutus kernel: ieee1394: sbp2: Logged into SBP-2 device
> Apr 13 22:10:34 brutus kernel:   Vendor: SAMSUNG   Model: SP1614N           Rev:     
> Apr 13 22:10:34 brutus kernel:   Type:   Direct-Access                      ANSI SCSI revision: 06
> Apr 13 22:10:34 brutus kernel: SCSI device sdb: 312581808 512-byte hdwr sectors (160042 MB)
> Apr 13 22:10:35 brutus kernel:  /dev/scsi/host2/bus0/target0/lun0: p1
> Apr 13 22:10:35 brutus kernel: Attached scsi disk sdb at scsi2, channel 0, id 0, lun 0
> Apr 13 22:10:35 brutus scsi.agent[3160]: disk at /devices/pci0000:00/0000:00:1e.0/0000:02:01.2/fw-host0/00024501e0454647/00024501e0454647-0/host2/2:0:0:0

Known issue. Try the latest 2.6.5-mm series of kernels, or use our repo
(linux1394.org) with 2.6.5 stock.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



