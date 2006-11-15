From: Dan Dennedy <dan@dennedy.org>
Subject: Re: [RFC PATCH] ieee1394: dv1394: schedule for feature removal
Date: Wed, 15 Nov 2006 01:12:33 -0700
References: <4551ECE4.2050003@s5r6.in-berlin.de>
	<200611140034.50234.dan@dennedy.org>
	<455A2139.3000208@s5r6.in-berlin.de>
In-Reply-To: <455A2139.3000208@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200611150012.34121.dan@dennedy.org>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Bill Fink <billfink@mindspring.com>, linux1394-devel@lists.sourceforge.net

On Tuesday 14 November 2006 12:04, Stefan Richter wrote:
> Dan Dennedy wrote:
> > On Sunday 12 November 2006 22:03, Bill Fink wrote:
> >> On Sun, 12 Nov 2006, Stefan Richter wrote:
> > good point. I suppose being one of the dv1394 developers, there are
> > advanced capabilities of dv1394 that are no longer as obvious or
> > difficult to setup after the 2.6 changes. Sometimes, I see that as a
> > bigger loss than it actually is.
>
> Is dv1394 still carrying all the functionality which can't be used
> anymore after the procfs interface went away?

Yes, it's all there, but accessible via ioctl as well. I was also referring to 
multi-channel usage, which requires manual setup of additional device files.

> > I think the question is... is dv1394 enough of a nuisance at the moment
> > to warrant this patch? I suppose if it's working good enough now and not
> > requiring much maintenance by the linux kernel and 1394 teams, we should
> > just leave it as is. Maybe we are too eager to cleanup.
> >
> > The last time I used it on kernel 2.6.17,7, it worked fine in its basic
> > capability.
> > Stefan, are you annoyed by it?
> > I am only annoyed by it from an application support perspective and that
> > is slowly going away.
>
> Not annoyed, but maybe somewhat afraid. (Fear of the unknown. :-)
>
>  - We have one open bug which is directly attributed to dv1394:
> http://bugzilla.kernel.org/show_bug.cgi?id=7121 (NULL pointer
> dereference in dv1394_remove_host when FireWire card was ejected)
>
>  - We have the task to implement suspend and resume for the driver
> stack. ohci1394 itself suspends and resumes OK now but next we have to
> look into the 1394 core and into each high-level driver.

two strikes - shows signs of withering...

>  - Generally, the presence of dv1394 is a potential burden on
> maintenance of ohci1394 because of their close ties. The same has to be
> said about video1394.

I will not count that as a strike because the new architecture is in place, 
but the interface is not yet adapted to it. (video1394 has no suitable 
replacement at this time, and the new architecture does not fully support its 
feature requirements.)

> None of these issues mean that we /have/ to remove dv1394. When I posted
> the RFC I expected it to be painless. But from Bill's and your
> explanation, it isn't as easy as I thought.
>
> Should I modify this patch, or do we simply drop it? We could defer the

I would like to keep it as a deadwood warning, but make it for June 2007. With 
it in place, it is more reasonable to respond to issues by pointing out that 
it is unmaintained and due for removal unless someone adopts it.

> removal indefinitely, but we should more actively communicate that there
> are now preferred alternatives to many of dv1394's uses.

I have been advocating the alternative, but not going out of my way such as 
seeking out all projects, communicating with them, and contributing patches.



