From: Ben Collins <bcollins@debian.org>
Subject: Re: [bug] ieee1394/sbp2 - sleeping in invalid context
Message-ID: <20030729122353.GK17019@phunnypharm.org>
References: <200307262224.13705.bhards@bigpond.net.au> <200307270346.50781.d_carpenter@sbcglobal.net> <20030727162450.GM490@phunnypharm.org> <200307292228.37368.bhards@bigpond.net.au>
Mime-Version: 1.0
In-Reply-To: <200307292228.37368.bhards@bigpond.net.au>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 29 05:41:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Brad Hards <bhards@bigpond.net.au>
Cc: dan carpenter <d_carpenter@sbcglobal.net>, linux1394-devel@lists.sourceforge.net

On Tue, Jul 29, 2003 at 10:28:33PM +1000, Brad Hards wrote:
> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA1
> 
> [Changing to a more appropriate list than lkml]
> 
> On Mon, 28 Jul 2003 02:24 am, Ben Collins wrote:
> > On Sun, Jul 27, 2003 at 03:46:50AM -0700, dan carpenter wrote:
> > > I think sbp2scsi_queuecommand is called from outside interrupt context. 
> > > The obvious but possibly wrong way to fix this would be to change the
> > > calls to hpsb_get_tlabel() to check in_atomic() instead of
> > > in_interrupt().
> >
> > This is fixed in the SVN repo now. I'll push to Linus soon.
> For what this is worth, I'm still seeing it in -test2. Maybe I need to switch 
> to subversion :-(

Current SVN repo isn't synced to Linus yet. Give it time.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/



