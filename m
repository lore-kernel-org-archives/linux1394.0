From: Ben Collins <bcollins@debian.org>
Subject: Re: small reset cleanup patch
Message-ID: <20030414223540.GS16706@phunnypharm.org>
References: <1050354563.1899.1806.camel@stevek> <20030414212351.GR16706@phunnypharm.org> <1050358540.1903.1812.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1050358540.1903.1812.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 14 15:42:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Mon, Apr 14, 2003 at 03:15:36PM -0700, Steve Kinneberg wrote:
> On Mon, 2003-04-14 at 14:23, Ben Collins wrote:
> > > @@ -902,8 +902,6 @@
> > >  	case RESET_BUS:
> > >  		DBGMSG(ohci->id, "devctl: Bus reset requested%s",
> > >  		       attempt_root ? " and attempting to become root" : "");
> > > -		set_phy_reg_mask (ohci, 1, 0x40 | (attempt_root ? 0x80 : 0));
> > > -		//set_phy_reg_mask (ohci, 1, 0x40 | (attempt_root ? 0x80 : 0));
> > >  		switch (arg) {
> > >  		case SHORT_RESET:
> > >  			phy_reg = get_phy_reg(ohci, 5);
> > 
> > 
> > Why comment this out? If it's not needed, I'd prefer just removing the
> > line. If it is "possibly needed, and commenting it out is just a test or
> > temporary", then I need more explanation on that.
> 
> The commented out line was a relic from the GASP backport patch I sent a
> while back that I forgot to clean out (i.e., it accidentally got into
> the source code when it shouldn't have).  This patch actually removes
> both lines: the commented out one and the non-commented out one (which
> are identical in every other way).  Just trying to clean up my mess.

Damn my eyes. It looked like a -/+, IOW a replacement. I see now that it
removes both lines. Sorry about that.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



