Subject: Re: debugging IEEE1394
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20021021172809.GD536@phunnypharm.org>
References: <200210202048.g9KKmObi015973@hirsch.in-berlin.de>
	<3DB3E7B1.1050908@mobileye.com> <1035209950.21042.2.camel@kino.dennedy.org>
	<3DB42C08.8040808@mobileye.com>
	<1035220452.21042.21.camel@kino.dennedy.org> 
	<20021021172809.GD536@phunnypharm.org>
Message-Id: <1035223438.21042.28.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 11:11:03 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Eyal Bagon <eyal@mobileye.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2002-10-21 at 13:28, Ben Collins wrote:
> On Mon, Oct 21, 2002 at 01:14:11PM -0400, Dan Dennedy wrote:
> > > On Wed, Oct 16, 2002 at 07:07:23PM +0200, Eyal Bagon wrote:
> > > 
> > >  > hello
> > >  >
> > >  > it seems that we are getting closer - I received :
> > >  >
> > >  > <7>ohci1394_0: Received OHCI evt_* error 0x3
> > >  > <3>ieee1394: ConfigROM quadlet transaction error for node 00:1023
> > >  >
> > >  > where should I look next ?
> > > 
> > That error is not significant IMO because that is nodemgr failing to
> > read a quadlet, and the function of the nodemgr is really not that
> > important at this time--except to produce the /proc/bus/ieee1394/devices
> 
> The ohci error is significant though. This error before seemed to be
> related to the need for a power-on signal to the device. In fact, I
> recall a patch that did exactly that and fixed the problem for a few
> ppl.
> 

OK, I did a little searching... there are a few threads in February 2002
maillist archives:
http://sourceforge.net/mailarchive/forum.php?thread_id=478958&forum_id=5389

http://sourceforge.net/mailarchive/forum.php?thread_id=498302&forum_id=5389

http://sourceforge.net/mailarchive/forum.php?thread_id=524869&forum_id=5389

http://sourceforge.net/mailarchive/forum.php?thread_id=524993&forum_id=5389

http://sourceforge.net/mailarchive/forum.php?thread_id=542713&forum_id=5389

Nothing really about power on, but they do indicate some tunings in
speed, retries, and nodemgr since kernel 2.4.18 was released.






