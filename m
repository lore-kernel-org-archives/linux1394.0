Subject: Re: [PATCH] firewire: fw-ohci: Bug fixes for packet-per-buffer support
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <476D20CD.1030807@s5r6.in-berlin.de>
References: <1198095998.2797.40.camel@pisces.mit.edu>
	<476D20CD.1030807@s5r6.in-berlin.de>
Date: Sat, 22 Dec 2007 09:42:43 -0500
Message-Id: <1198334563.3354.2.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 2007-12-22 at 15:35 +0100, Stefan Richter wrote:
> David Moore wrote:
> > I would greatly appreciate testing by those who have a DV devices and
> > other types of iso streamers to make sure I didn't cause any
> > regressions.
> 
> As mentioned in the "v3 Dynamically allocate..." thread, I tested it
> with dvgrab on FW323 in OHCI 1.0 flavor and only got the minor (?)
> regression due to that other patch.
> 

This one should be independent of the other patch, so we can wait longer
on the other if it becomes necessary.

> > Stefan, with this patch, I'm hoping that libdc1394 will work with all
> > your OHCI 1.0 controllers now.
> 
> Seems to work fine with coriander on the FW323.  Have yet to try this on
> the PC with the four or so other cards.

Great!

-David




