From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.6.0-test7 nforce2 ipod problem
Message-ID: <20031026190857.GC7904@phunnypharm.org>
References: <200310170024.01678.adq_dvb@lidskialf.net> <200310230136.22824.adq_dvb@lidskialf.net> <200310261655.00647.adq_dvb@lidskialf.net> <200310261740.42958.adq_dvb@lidskialf.net>
Mime-Version: 1.0
In-Reply-To: <200310261740.42958.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 26 11:24:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew de Quincey <adq_dvb@lidskialf.net>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Oct 26, 2003 at 05:40:42PM +0000, Andrew de Quincey wrote:
> 
> > Linux actually worked for one trial... it saw the device, and I could use
> > it normally.
> 
> This seems to be caused by a weirdness on reboot.. I've just seen it again.
> 
> Very occasionally when the machine is rebooted, the ipod shows its "connected" 
> screen. Its like the reboot somehow causes the device on the firewire bus to 
> be initialised as they should be when they're plugged in.
> 
> When this occurs, linux detects the ipod fine, and it works properly.

Further proof to blame the nForce. Let me see if I can get some info
about this from my nVidia contact.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



