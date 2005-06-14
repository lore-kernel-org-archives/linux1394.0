Message-Id: <200506142104.j5EL4GcM024976@netlx050.vf.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
Subject: RE: remote isochronous resource allocation
MIME-Version: 1.0
In-Reply-To: <1118756718.4941.52.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 14 14:06:20 2005
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Dan Dennedy' <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Yes, Linux ohci1394 running on OHCI-compliant hardware. 
I have tried the same program on two adapters, but both gave the same
result. 
Probably it is a problem in the hardware, since the signal doesnt go to
software at all. 

Yuchen  

> -----Original Message-----
> From: Dan Dennedy [mailto:dan@dennedy.org] 
> Sent: Tuesday, June 14, 2005 3:45 PM
> To: Zhang Yuchen
> Cc: linux1394-devel@lists.sourceforge.net
> Subject: Re: remote isochronous resource allocation
> 
> What model of device (or Linux ohci1394?) is the remote node 
> that is the manager?
> 
> On Tue, 2005-06-14 at 15:40 +0200, Zhang Yuchen wrote:
> > HI, all,
> > 
> > I am just trying to implement isochronous resource 
> allocation between 
> > two
> > nodes: one normal node and one manager.
> >  Strange problem: the read and lock of "channel" are quite 
> ok, but the 
> > read of "bandwidth" fails eveytime.
> > According to the OHCI spec, the access to these registers 
> are handled 
> > directly by physical response unit, and that's proved since I didnt 
> > see any message printed from the interrupt handler. But why 
> the read 
> > of "bandwidth" fails?
> > 
> > Btw, the same code works quite well on local, ie. the 
> manager is local node.
> > 
> > 
> > Looking forward to comments and/or suggestions. 
> > 
> > Zhang Yuchen, MSc. Student
> > Control Lab.
> > Faculty of Electrical Engineering
> > University of Twente
> > The Netherlands
> > 
> > 
> > 
> > -------------------------------------------------------
> > This SF.Net email is sponsored by: NEC IT Guy Games.  How 
> far can you 
> > shotput a projector? How fast can you ride your desk chair 
> down the office luge track?
> > If you want to score the big prize, get to know the little guy.  
> > Play to win an NEC 61" plasma display: 
> http://www.necitguy.com/?r=20 
> > _______________________________________________
> > mailing list linux1394-devel@lists.sourceforge.net
> > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 




