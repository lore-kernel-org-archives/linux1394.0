Subject: Re: nodemgr in linux-2.4 = broken
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <200303272057.h2RKuurw021255@hirsch.in-berlin.de>
References: <200303272057.h2RKuurw021255@hirsch.in-berlin.de>
Message-Id: <1048800952.9511.1084.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 27 13:36:55 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-03-27 at 16:58, Stefan Richter wrote:
> >> Guys, nodemgr in linux-2.4 is seriously broken. It is causing lots of
> >> crashes when inserting/removing the ohci1394 driver. [...]
> > I have noticed this too, and why I am using a slighter older revision at
> > the client in Florida--my ohci1394.c reports Rev 810. I applied my
> > nodemgr/sbp2 logical unit patch to this revision, and it is stable. I
> > think we should start looking at diffs after Rev 810. [...]
> 
> This is not what I observe here. I see a specific problem in the
> nodemgr that is *very* old. This particular problem is obviously
> the same in Rev 5xx, 7xx, 8xx. I plan to look into this since I

I do not deny your claim, but let me put it this way... something after
Rev 810 made ieee1394 extremely less stable for me. Do you deny that 810
is more stable than a later Rev? A recently introduced bug is typically
easier to chase down than a 2 year old bug.





