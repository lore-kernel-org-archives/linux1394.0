From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.6.0-test7 nforce2 ipod problem
Message-ID: <20031017011438.GJ866@phunnypharm.org>
References: <200310170024.01678.adq_dvb@lidskialf.net> <200310170133.37099.adq_dvb@lidskialf.net> <20031017004731.GI866@phunnypharm.org> <200310170151.31772.adq_dvb@lidskialf.net>
Mime-Version: 1.0
In-Reply-To: <200310170151.31772.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 16 18:18:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew de Quincey <adq_dvb@lidskialf.net>
Cc: linux1394-devel@lists.sourceforge.net

> > Also, what is the output of these files:
> >
> > /sys/bus/ieee1394/devices/fw-host0/selfid_count
> 1
> 
> > /sys/bus/ieee1394/devices/fw-host0/nodes_active
> 1
> 
> > /sys/bus/ieee1394/devices/fw-host0/node_count
> 1

Well, we only got one selfid, and only show one active node. This is all
outside the realm of the kernel, and down to the hardware. We can't
force it to see something, we can only probe what it tells us is there.
And it's not telling us about the iPod.

Is this the same whether the iPod is attached at module load or not?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



