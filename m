From: Matthew Spencer <mxs@adv.sonybpe.com>
Subject: Re: IRQ rate for DV
In-Reply-To: <3DB82155.3030302@k-3d.com>
Message-ID: <Pine.LNX.4.44.0210250907330.1740-100000@jeckle.adv>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 02:10:02 2002
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Timothy M. Shead" <tshead@k-3d.com>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, 24 Oct 2002, Timothy M. Shead wrote:

> Matthew Spencer wrote:
> > Hi all,
> > I am now having much more success with the 1394 drivers (after some 
> > initial mistakes), but I do have one question.  I asked a while back what 
> > the IRQ rate for a live DV stream would be, and the answer came back 'as 
> > low as 2 per frame', but what I am actually seeing it ~400 per frame.
> 
> How do you obtain this measurement?  I have a couple of systems, one 
> that has no trouble capturing DV, and one (with a faster CPU, no less) 
> that drops frames regularly - it would be nice to see if there's a 
> correlation in IRQ rate, and nice to see if it could be used as a 
> predictor of performance.
> 
> Many thanks,
> Tim Shead
> 

I calculated the IRQ rate by examining /proc/interrupts over a delay of a 
number of seconds.  You can calculate the exact time difference between 
viewings of /proc/interrupts by looking at the difference between the 
timer entries (the number of timer ticks per second is architecture 
dependant tho).

Mat.




*************************************************************************
The information contained in this message or any of its
attachments may be privileged and confidential and intended 
for the exclusive use of the addressee. If you are not the
addressee any disclosure, reproduction, distribution or other
dissemination or use of this communication is strictly prohibited
*************************************************************************



