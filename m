Message-Id: <200502252049.j1PKnJSn001604@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
Subject: Re: how to keep the iso DMA controller awake?
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 25 12:53:35 2005
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Zhang Yuchen wrote:
[inserting empty packets]
>  ok, this is a solution to keep the controller awake. BUT, it will generate
> interrupts at a high rate (at least once per 125us) in the receving side. Am
> I right?

I am neither a FireWire application developer nor did I ever read the
link layer specs carefully enough. I do not know whether it is necessary
or unavoidable to have an interrupt generated on every single packet.

> BTW, how do you let the stream be continuing over periodes? Do you mean to
> link the end of the DMA buffer list to the head, so the controller will
> never reach the end of the "ring"? 

See above. But I am sure somebody else here can help. Or maybe the OHCI
spec answers this.
-- 
Stefan Richter
-=====-=-=-= --=- ==--=
http://arcgraph.de/sr/




