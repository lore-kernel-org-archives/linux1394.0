From: Ben Collins <bcollins@debian.org>
Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
Message-ID: <20040301202646.GG1078@phunnypharm.org>
References: <20040301041558.GJ1078@phunnypharm.org> <40438FC3.60009@bitplanet.net> <20040301201152.GD1078@phunnypharm.org> <40439D45.1040900@bitplanet.net>
Mime-Version: 1.0
In-Reply-To: <40439D45.1040900@bitplanet.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  1 12:44:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian H?gsberg <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Mar 01, 2004 at 09:29:57PM +0100, Kristian H?gsberg wrote:
> Ben Collins wrote:
> >On Mon, Mar 01, 2004 at 08:32:19PM +0100, Kristian H?gsberg wrote:
> >
> >>Ben Collins wrote:
> >>
> >>>Anyone using these drivers willing to make the changes to support the
> >>>rawiso code (iso.c) as opposed to directly accessing OHCI? This would
> >>>decouple these drivers from OHCI1394 and would make them more portable
> >>>for new adapters (or adapters on embedded systems).
> >>
> >>As for amdtp, I would rather just remove it (and cmp.o with it) instead 
> >>of rewriting it.  It has problems with keeping transmission going across 
> >>bus-resets, and with the new raw1394 iso api, the whole thing would be 
> >>better of as a userspace library (e.g. libiec61883).
> >>
> >>I dont think there ever was many users of this driver anyway :/
> >
> >Is userspace done and ready for use?
> 
> Not that I know of... there was talk about a libiec61883 earlier, but 
> nothing has happened there.  Do you want a userspace replacement before 
> removing the driver?

Definitely.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



