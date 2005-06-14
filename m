Subject: Re: remote isochronous resource allocation
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <200506141338.j5EDcbK31079@linuxupdserver.utsp.utwente.nl>
References: <200506141338.j5EDcbK31079@linuxupdserver.utsp.utwente.nl>
Message-Id: <1118756718.4941.52.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 14 06:54:07 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Zhang Yuchen <y.zhang-4@student.utwente.nl>
Cc: linux1394-devel@lists.sourceforge.net

What model of device (or Linux ohci1394?) is the remote node that is the
manager?

On Tue, 2005-06-14 at 15:40 +0200, Zhang Yuchen wrote:
> HI, all, 
> 
> I am just trying to implement isochronous resource allocation between two
> nodes: one normal node and one manager.
>  Strange problem: the read and lock of "channel" are quite ok, but the read
> of "bandwidth" fails eveytime. 
> According to the OHCI spec, the access to these registers are handled
> directly by physical response unit, and that's proved
> since I didnt see any message printed from the interrupt handler. But why
> the read of "bandwidth" fails? 
> 
> Btw, the same code works quite well on local, ie. the manager is local node.
> 
> 
> Looking forward to comments and/or suggestions. 
> 
> Zhang Yuchen, MSc. Student
> Control Lab.
> Faculty of Electrical Engineering
> University of Twente 
> The Netherlands
> 
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by: NEC IT Guy Games.  How far can you shotput
> a projector? How fast can you ride your desk chair down the office luge track?
> If you want to score the big prize, get to know the little guy.  
> Play to win an NEC 61" plasma display: http://www.necitguy.com/?r=20
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




