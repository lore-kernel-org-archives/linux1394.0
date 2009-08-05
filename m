Message-ID: <4A79CD36.8040406@s5r6.in-berlin.de>
Date: Wed, 05 Aug 2009 20:19:34 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: nosy with PCILynx (not v2)
References: <254541667.3764951249387333064.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <254541667.3764951249387333064.JavaMail.root@zimbra1-e1.priv.proxad.net>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olivier Cloirec <olivier.cloirec@free.fr>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Olivier Cloirec wrote:
[with Windows on the bus]
> Something interesting is that when one bus reset occurs, I got the
> following output from nosy:
> 770459  phy config: set_gap_count=8
> 770942  bus reset
> 770944  self id: phy_id=01, link active, gap_count=8, speed=S400
> 770958  self id: phy_id=02, link active, gap_count=8, speed=S400, irm contender, initiator
> 
> Is the set_gap_count=8 important? Usually, I find gap_count=63.

This is the bus manager code of Windows' 1394 stack performing "gap 
count optimization".  The gap count is a PHY variable from which PHYs 
derive some bus timings that govern asynchronous arbitration.  Larger 
buses (many nodes or long cables or PHYs with above average repeater 
delay) need a larger gap count.

A too small gap count would result in two nodes occasionally attempting 
to send at the same time, and thus cause transaction failures.  So this 
is indeed relevant here.  But (1.) gap count 8 is OK for just two cable 
hops and a 1394-1995 or 1394a repeater in the middle, even with 4m cable 
length, (2.) your Nosy logs contain the same failures at the outset 
while the gap count is still up at the default and maximum of 63.  So, 
this latter point shows that the gap count modification is very probably 
_not_ impacting your results.
-- 
Stefan Richter
-=====-==--= =--- --=-=
http://arcgraph.de/sr/



