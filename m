From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.6.0-test7 nforce2 ipod problem
Message-ID: <20031017004731.GI866@phunnypharm.org>
References: <200310170024.01678.adq_dvb@lidskialf.net> <200310170121.12750.adq_dvb@lidskialf.net> <20031017002344.GG866@phunnypharm.org> <200310170133.37099.adq_dvb@lidskialf.net>
Mime-Version: 1.0
In-Reply-To: <200310170133.37099.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 16 17:50:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew de Quincey <adq_dvb@lidskialf.net>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Oct 17, 2003 at 01:33:36AM +0100, Andrew de Quincey wrote:
> 
> > Did you try connecting and disconnecting the iPod? Does anything show up
> > in /sys/bus/ieee1394/devices/?
> 
> Yup, and rebooting etc.
> 
> /sys/bus/ieee1394/devices:
> 00046103cd94479f@  fw-host0@
> 
> (This is what I saw with the vanilla 2.6-test7 drivers)
> 
> 
> The ipod is not "seen" on the bus (with either the CVS or -test7 drivers). 
> Normally when plugging it in, you get a thing saying "Do not disconnect". 
> This does not occur.
> 
> I do however see the "Charging" screen if I leave it for a bit, so it is able 
> to get power from the ieee1394 cable.

Does connecting and disconnecting the iPod cause a bus reset to occur?
Also, what is the output of these files:

/sys/bus/ieee1394/devices/fw-host0/selfid_count
/sys/bus/ieee1394/devices/fw-host0/nodes_active
/sys/bus/ieee1394/devices/fw-host0/node_count

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



