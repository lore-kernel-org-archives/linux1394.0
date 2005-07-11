Message-ID: <42D36871.60509@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: eth1394 needs a hack
References: <smsovjj2.1121066022.9737200.khali@localhost>	 <42D2AC3B.4040800@s5r6.in-berlin.de>	 <20050711181616.GE8186@phunnypharm.org>	 <42D2C189.1060507@s5r6.in-berlin.de> <1121132670.6688.7.camel@localhost.localdomain>
In-Reply-To: <1121132670.6688.7.camel@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 11 23:52:24 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Steve Kinneberg wrote:
> There are OHCI chips out there that can only handle 1024 byte async
> packets at S400.  When I was working on eth1394, I had access to one.
> They are quite old now as most newer OHCI chips implement internal FIFOs
> that can hold multiple 2048 (or 4096 byte for 1394b) I believe.

I have such a card (NEC based CardBus card) but can't test it with the
eth1394 workaround since my Linux notebook is dismantled right now.
-- 
Stefan Richter
-=====-=-=-= -=== -==--
http://arcgraph.de/sr/



