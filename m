From: Ben Collins <bcollins@debian.org>
Subject: Re: sysfs block device path points to legacy
Message-ID: <20040129221914.GB1788@phunnypharm.org>
References: <20031206214631.GA8736@suse.de> <20031207011919.GD586@phunnypharm.org> <20040102162933.GA31417@suse.de> <20040105163622.GZ5570@phunnypharm.org> <20040129171203.GA27009@suse.de> <20040129211715.GA1788@phunnypharm.org> <20040129215059.GA10363@suse.de>
Mime-Version: 1.0
In-Reply-To: <20040129215059.GA10363@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 31 03:02:47 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Jan 29, 2004 at 10:50:59PM +0100, Olaf Hering wrote:
>  On Thu, Jan 29, Ben Collins wrote:
> 
> > > Now someone has to fill in some useful content, and rename the file to
> > > something else.
> > 
> > Done.
> 
> I see a subdirectory <guid>-0. Can there be more than one, like
> <guid>-1?

Yeah, but the guid is the same no matter what. That may be an issue for
uniqueness. We might want to put the ud id in that file aswell.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



