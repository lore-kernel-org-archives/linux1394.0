From: Bill Fink <billfink@mindspring.com>
Subject: Re: Arrggghhh!
Message-Id: <20030627102301.08ec92f5.billfink@mindspring.com>
In-Reply-To: <1056722454.22429.46.camel@dan>
References: <1056675655.729.26.camel@lappy2.localdomain>
	<1056722454.22429.46.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 27 07:32:06 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: tal@vextech.net, linux1394-devel@lists.sourceforge.net

On 27 Jun 2003, Dan Dennedy wrote:

> On Thu, 2003-06-26 at 21:00, tal wrote:
> > Two weeks ago I had no problems capturing from a camera, and using a dvd
> > burner. Not now though. E.g. Kino tells me there's no camera attached,
> > or it's powered off. Going back to basics with gscanbus I get:
> 
> > Reading the archives implies I should be using a later kernel. Well, I
> > was on 2.4.21 with the preempt patch. In desperation I've resorted to a
> > vanilla 2.4.21. Same results. I've also tried a few -pre and -rc patches
> > on 2.4.20. Still no joy.
> 
> Recent versions are not working correctly with my DV camera. The DV
> camera tries to become root (it is cycle master capable), but linux1394
> nodemgr sees that it is not fully IRM, and it issues a bus reset from
> which it loops and never recovers. I'll have to test this again when I
> get a chance and see what can be done. Maybe the same thing is
> happenning for you. This results in an error in dmesg of "The root node
> is not cycle master capable" Another developer submitted a patch to our
> Subversion 3 days ago that affects this piece of code; so I definitely
> need to retest.

This sounds like the same kind of problem I'm having with my Sony
DV media converter.  In my case, it goes into a bus reset loop if
the Sony box is powered on when I load all the Linux IEEE1394 drivers.
If I power up the Sony box after the drivers are loaded, then there
is no bus reset loop and the Sony box works fine.

						-Bill



