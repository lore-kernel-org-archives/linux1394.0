Subject: Re: small reset cleanup patch
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030414212351.GR16706@phunnypharm.org>
References: <1050354563.1899.1806.camel@stevek> 
	<20030414212351.GR16706@phunnypharm.org>
Message-Id: <1050358540.1903.1812.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 14 15:16:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Mon, 2003-04-14 at 14:23, Ben Collins wrote:
> > @@ -902,8 +902,6 @@
> >  	case RESET_BUS:
> >  		DBGMSG(ohci->id, "devctl: Bus reset requested%s",
> >  		       attempt_root ? " and attempting to become root" : "");
> > -		set_phy_reg_mask (ohci, 1, 0x40 | (attempt_root ? 0x80 : 0));
> > -		//set_phy_reg_mask (ohci, 1, 0x40 | (attempt_root ? 0x80 : 0));
> >  		switch (arg) {
> >  		case SHORT_RESET:
> >  			phy_reg = get_phy_reg(ohci, 5);
> 
> 
> Why comment this out? If it's not needed, I'd prefer just removing the
> line. If it is "possibly needed, and commenting it out is just a test or
> temporary", then I need more explanation on that.

The commented out line was a relic from the GASP backport patch I sent a
while back that I forgot to clean out (i.e., it accidentally got into
the source code when it shouldn't have).  This patch actually removes
both lines: the commented out one and the non-commented out one (which
are identical in every other way).  Just trying to clean up my mess.


-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




