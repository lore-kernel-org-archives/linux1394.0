From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.6.0-test7 nforce2 ipod problem
Message-ID: <20031017131403.GL866@phunnypharm.org>
References: <200310170024.01678.adq_dvb@lidskialf.net> <200310170151.31772.adq_dvb@lidskialf.net> <20031017011438.GJ866@phunnypharm.org> <200310170935.32397.adq_dvb@lidskialf.net>
Mime-Version: 1.0
In-Reply-To: <200310170935.32397.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 17 06:17:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew de Quincey <adq_dvb@lidskialf.net>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Oct 17, 2003 at 09:35:32AM +0100, Andrew de Quincey wrote:
> 
> > Well, we only got one selfid, and only show one active node. This is all
> > outside the realm of the kernel, and down to the hardware. We can't
> > force it to see something, we can only probe what it tells us is there.
> > And it's not telling us about the iPod.
> >
> > Is this the same whether the iPod is attached at module load or not?
> 
> Yeah, I've tried lots of different combinations.. plugging it in after the 
> modules are loaded, leaving it in, replugging it etc with no luck.

Ok, I'm going to send you a patch later that exports a file to /sys that
shows how many bus resets have occured. I want to see if plug/unplug is
doing anything.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



