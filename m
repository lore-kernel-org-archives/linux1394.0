Message-Id: <200502251902.j1PJ2io08015@netlx050.vf.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
Subject: RE: how to keep the iso DMA controller awake?
MIME-Version: 1.0
In-Reply-To: <421F2AB1.2070104@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 25 11:05:31 2005
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

 ok, this is a solution to keep the controller awake. BUT, it will generate
interrupts at a high rate (at least once per 125us) in the receving side. Am
I right?

BTW, how do you let the stream be continuing over periodes? Do you mean to
link the end of the DMA buffer list to the head, so the controller will
never reach the end of the "ring"? 

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net 
> [mailto:linux1394-devel-admin@lists.sourceforge.net] On 
> Behalf Of Stefan Richter
> Sent: Friday, February 25, 2005 2:40 PM
> To: linux1394-devel@lists.sourceforge.net
> Subject: Re: how to keep the iso DMA controller awake?
> 
> Zhang Yuchen wrote:
> > On OHCI 1394 board, the iso DMA controller will go to sleep 
> if  there 
> > is no data to send in one cycle. Then it may take 200-300 
> us to wake 
> > it up. Am I right?
> > If it is true, how to prevent that? I.e is there a way to 
> keep the iso 
> > DMA controller awake even if there is no data for sending?
> 
> I don't know if this is related, but if a stream is supposed 
> to continue over periods without available data, stream 
> packets with zero payload should be sent.
> --
> Stefan Richter
> -=====-=-=-= --=- ==--=
> http://arcgraph.de/sr/
> 
> 
> -------------------------------------------------------
> SF email is sponsored by - The IT Product Guide
> Read honest & candid reviews on hundreds of IT Products from 
> real users.
> Discover which products truly live up to the hype. Start reading now.
> http://ads.osdn.com/?ad_id=6595&alloc_id=14396&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 




