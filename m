From: Ben Collins <bcollins@debian.org>
Subject: Re: DViCO Momobay FX-2 under 2.4.22/NForce2. What did i miss ?
Message-ID: <20030831224545.GB554@phunnypharm.org>
References: <200308311954.h7VJsrha018826@hirsch.in-berlin.de> <1062360024.30544.144.camel@lotte.street-vision.com> <1062361510.19995.5.camel@localhost>
Mime-Version: 1.0
In-Reply-To: <1062361510.19995.5.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug 31 15:59:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephane LOEUILLET <any@gmane.org>
Cc: Justin Cormack <justin@street-vision.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>, news@gmane.org, 1394 <linux1394-devel@lists.sourceforge.net>

On Sun, Aug 31, 2003 at 10:25:10PM +0200, Stephane LOEUILLET wrote:
> hello,
> 
> > or you are missing sd_mod for scsi disks... try modprobe sd_mod
> 
> call me dumb : i was missing sd_mod. i compiled it as a module but did
> not put it in my module.autoload list, nor i thought about it missing.
> 
> in fact, i thought that scsi_mod handled the scsi harddrives, but it is
> just the scsi core module.
> 
> shame on me and sorry for all this.
> 
> 
> just a little question :
> 
> what is the real max speed : S400 or S800 ?
> 
> 
> /proc/scsi/sbp2_0/0 content => S800
> kernel log => S400
> 

S800 is the max supported by the sbp2 driver, and S400 is the one
supported by your device.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



