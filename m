Subject: Re: multiple LUN support?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <OLEAJILPACPICKCLJJHCEEKCDHAA.jamesg@uroam.com>
References: <OLEAJILPACPICKCLJJHCEEKCDHAA.jamesg@uroam.com>
Message-Id: <1047331777.3259.5.camel@dvd.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 10 13:33:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: jamesg@uroam.com
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Ben Collins <bcollins@debian.org>, iowa@gmx.net

I am also working with DVD-RW and DVD+RW drives over 1394. Tools that
use the SCSI generic interface work okay with DVD-R/RW. However,
dvd+rw-tools is using the SCSI CDROM interface, and it always reports a
read only filesystem even though I changed permissions on the devfs
filename. Also, I recall trying to use the raw driver interface on a
DVD-RW drive and running into the same problem. Is there something
within sbp2.c that is flagging these devices with a read only
filesystem? I am starting to look in the source now, but hopefully it is
a quick answer.

I have experience with parsing config ROM, so I will look at nodemgr
changes required. Thanks for the hint.

+-DRD-+

On Mon, 2003-03-10 at 16:11, James Goodwin wrote:
> > On Mon, Mar 10, 2003 at 10:17:59AM -0500, Dan Dennedy wrote:
> > > Thanks for raising the issue again. My current client has a Powerfile
> > > DVD changer they would like me to get working--at a lower priority to
> > > some other tasks, though. I don't have any more information to add at
> > > the moment, however.
> >
> > [Ben] I just downloaded the sbp2 spec and I think I may get some time to
> mess
> > with this issue.
> 
> fyi... The sbp2 driver currently has all the necessary hooks to support this
> (I think). The part that is missing is the nodemgr portion. The nodemgr
> needs to be able to deal with multiple unit directories. There was a
> hack/patch to nodemgr floating around a long time ago, where we were able to
> support a multi-LUN DVD jukebox (well, I never saw it, but the guy had it
> working).    =)
> 
> Cheers,
> --James





