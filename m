Message-ID: <421F2AB1.2070104@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: how to keep the iso DMA controller awake?
References: <200502250027.j1P0RlU01089@netlx014.civ.utwente.nl>
In-Reply-To: <200502250027.j1P0RlU01089@netlx014.civ.utwente.nl>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 25 05:49:43 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Zhang Yuchen wrote:
> On OHCI 1394 board, the iso DMA controller will go to sleep if  there is no
> data to send in one cycle. Then it may take 200-300 us to wake it up. Am I
> right? 
> If it is true, how to prevent that? I.e is there a way to keep the iso DMA
> controller awake even if there is no data for sending? 

I don't know if this is related, but if a stream is supposed to continue
over periods without available data, stream packets with zero payload
should be sent.
-- 
Stefan Richter
-=====-=-=-= --=- ==--=
http://arcgraph.de/sr/



