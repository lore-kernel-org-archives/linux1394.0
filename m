Subject: Re: What happened to raw1394_iso_xmit_init?!?!
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <1046454661.6571.2101.camel@stevek>
References: <3E5EA4BB.7020507@keyww.com>  <20030228010432.A26467@morpheus> 
	<1046454661.6571.2101.camel@stevek>
Message-Id: <1046456171.6572.2118.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 10:17:06 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Another note:  This patch is not intended to be directly applied to any
of the SVN code.  It will definitely break sbp2 on 2.4 kernels.  Maybe
some of the other modules as well.  It is only meant as a starting point
for back-porting rawiso to 2.4.

On Fri, 2003-02-28 at 09:50, Steve Kinneberg wrote:
> On Thu, 2003-02-27 at 22:04, Dan Maas wrote:
> > Until I get the back-port going, you'll have to continue to use the
> > SVN trunk. Which probably means kernel 2.5 for recent revs of the
> > trunk - it's getting harder and harder to get it to work on 2.4.x.
> 
> Dan,
> Here's a little patch that I have that allows me to use SVN trunk
> version of ohci1394, ieee1394, raw1394, and eth1394 on 2.4 kernel.  You
> may be able to use this as a starting point.
> 
> Just copy all the files used to build the ohci1394, ieee1394, and
> raw1394 modules as well as the Makefile to your 2.4 kernel.  The patch
> *should* apply without too many problems.  If you want the OUI database,
> you'll need to tweek the Makefile and nodemgr.c portions of the patch
> first.
> 
> (Note that the patch is against trunk version 803)
> 
> Hope this helps,
> -- 
> Steve Kinneberg
> ACM Systems
> 3034 Gold Canal Drive
> Rancho Cordova, CA  95670
> Phone: (916) 463-7987
> Email: kinnebergsteve@acmsystems.com
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




