From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.6 sbp2 runs only at half speed
Message-ID: <20040427132858.GX3647@phunnypharm.org>
References: <20040426085920.GA26119@suse.de> <20040426121226.GK3647@phunnypharm.org> <20040426141040.GD5000@suse.de> <1083017691.1849.1.camel@gaston>
Mime-Version: 1.0
In-Reply-To: <1083017691.1849.1.camel@gaston>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 27 07:08:00 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Benjamin Herrenschmidt <benh@kernel.crashing.org>
Cc: Olaf Hering <olh@suse.de>, linux1394-devel@lists.sourceforge.net

On Tue, Apr 27, 2004 at 08:14:52AM +1000, Benjamin Herrenschmidt wrote:
> On Tue, 2004-04-27 at 00:10, Olaf Hering wrote:
> >  On Mon, Apr 26, Ben Collins wrote:
> > 
> > > > /dev/sda:
> > > >  Timing buffer-cache reads:   800 MB in  2.01 seconds = 398.47 MB/sec
> > > >  Timing buffered disk reads:   16 MB in  3.10 seconds =   5.17 MB/sec
> > > 
> > > I get this on sparc64 with 2.6.6-rc2:
> > > 
> > >  Timing buffer-cache reads:   544 MB in  2.00 seconds = 272.00 MB/sec
> > >  Timing buffered disk reads:   60 MB in  3.06 seconds =  19.61 MB/sec
> > 
> > same on an intel sony system. doh! ppc32 broken.
> > 
> > Benh, I assign that to you.  ;)
> 
> No clue, there's nothing ppc32 specific in the FW stack, except some
> bits of the ohci driver, but those should affect recent machines and
> they have been there for ages anyway

Does this same problem show for standard scsi disks in the same machine?
Is there any sort of profiling on ppc32 that might show where the
bottleneck is?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



