From: Ben Collins <bcollins@debian.org>
Subject: Re: iSight
Message-ID: <20030819025248.GN11951@phunnypharm.org>
References: <sa7k79ccg6p.wl%t@keshi.org>
Mime-Version: 1.0
In-Reply-To: <sa7k79ccg6p.wl%t@keshi.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug 18 20:11:30 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: YAEGASHI Takeshi <t@keshi.org>
Cc: linux1394-devel@lists.sourceforge.net

> First, are there any useful 1394 diagnostic tools for 2.6.0 kernels to
> dump CSR ROM contents?  /proc/bus/ieee1394/devices is no longer
> available, sysfs is not very useful to show.

Should be easy to write a script that can take sysfs data and output
/proc/bus/ieee1394/devices like info.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



