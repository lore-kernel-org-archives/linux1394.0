From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: SCSI Hotplug Patch?
Message-ID: <NDBBLGIKBJENLAMOLFHGAEBFCLAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20030709131457.GK5830@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  9 07:53:04 2003
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>, Linux-1394-Users <linux1394-user@lists.sourceforge.net>

Thanks for the fast response Ben.

Sorry for being dense, but which define do I uncomment? sbp2.c is about 3200
lines long, and I am grepping 34 #define statements... ;-)

I see a note from 03/07/01 about undefining SBP2_SUPPORT_INITIAL_BUS_SCAN,
but that doesn't sound quite right as I don't see this in sbp2.c anywhere
except in this comment.

Thanks in advance,
Mark

> -----Original Message-----
> From: Ben Collins [mailto:bmc@phunnypharm.org]On Behalf Of Ben Collins
> Sent: Wednesday, July 09, 2003 6:15 AM
> To: Mark Knecht
> Cc: Linux-1394-X-Dev; Linux-1394-Users
> Subject: Re: SCSI Hotplug Patch?
>
>
> On Wed, Jul 09, 2003 at 07:30:31AM -0700, Mark Knecht wrote:
> > Hi,
> >    In a recent thread it was recommended to use the 'SCSI
> Hotplug Patch'.
> > I'm looking for this patch for the 2.4.21 kernel. Does anyone
> know where to
> > get it officially?
> >
> >    Googling around I found this one -
> http://lwn.net/Articles/12723/ - which
> > is actually for 2.4.19.
> >
> >    I'm still looking, but would certainly appreciate a more definitive
> > answer.
>
> I need to add this to the website. Attached. Remember to uncomment the
> define to make use of it in sbp2.c.
>
> --
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> Deqo       - http://www.deqo.com/
>





