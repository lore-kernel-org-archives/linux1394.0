From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.6.0-test7 nforce2 ipod problem
Message-ID: <20031026190756.GB7904@phunnypharm.org>
References: <200310170024.01678.adq_dvb@lidskialf.net> <200310221922.44543.adq_dvb@lidskialf.net> <200310230136.22824.adq_dvb@lidskialf.net> <200310261655.00647.adq_dvb@lidskialf.net>
Mime-Version: 1.0
In-Reply-To: <200310261655.00647.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 26 11:23:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew de Quincey <adq_dvb@lidskialf.net>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Oct 26, 2003 at 04:55:00PM +0000, Andrew de Quincey wrote:
> 
> > Its working fine in Windows XP however (dual booted on the same machine).
> 
> Very weird! None of the earlier kernels worked either. 
> Windows XP always works no matter what.
> Linux actually worked for one trial... it saw the device, and I could use it 
> normally.
> However, apart from that one time it doesn't see the ipod.
> 
> It is not the ipod: I have tried it on another non-nforce machine (under 
> linux) and it is fine. I have tried another ipod on the nforce machine, and 
> it does not work either.
> 
> This looks like linux is not doing something correctly. 
> 
> Does anyone happen to have the nforce2 docs for the firewire controller? If 
> they're under an NDA, I can send information and try patches....

If the nforce chip is not working, it's because the chip is broken. The
ohci1394 is generic, and implements a driver for OHCI compliant chips.

We've had a workaround in the past to get the nForce OHCI working.
nVidia actually sent me an nForce ASUS motherboard so I can keep things
working, and they do for my dv camera and LaCie SBP-2 drive (S800 even).

Maybe I need to get an iPod.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



