Message-ID: <487E05F0.6020604@s5r6.in-berlin.de>
Date: Wed, 16 Jul 2008 16:30:08 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Iso header timestamp
References: <1215920480.17963.35.camel@pisces.mit.edu>	<4879E537.5070807@s5r6.in-berlin.de>	<1215966984.17963.55.camel@pisces.mit.edu>	<487A50C9.8060907@s5r6.in-berlin.de>	<1215984773.7646.3.camel@pisces.mit.edu>	<487B20A4.10509@joow.be>	<487B919D.2010008@s5r6.in-berlin.de>	<487C696C.5030909@joow.be>
	<487CCCAC.6090506@s5r6.in-berlin.de> <487DACB8.9040408@joow.be>
	<487DBB6B.5020201@s5r6.in-berlin.de> <487DE038.8080902@joow.be>
In-Reply-To: <487DE038.8080902@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: David Moore <dcm@MIT.EDU>, linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
> Stefan Richter wrote:
>> In case of SBP-2 and IP over 1394, the payload needs to be passed
>> through untouched.

(Not actually "untouched" in a strict sense, but in the original byte
order.)

> In that case it's not possible indeed, unfortunately.

Well, it is possible; it's just inefficient as the CPU would have to
reconvert everything.

But let's remember that the noByteSwapData feature makes sense in
environments where there is a dominating use case which benefits from
it.  Hence another possibly sufficient way to implement the SBP-2 and
IP-over-1394 side of it could be that these drivers simply refuse to
bind to devices on a bus which has noByteSwapData switched on.

Don't get me wrong; I'm not fundamentally opposed to such a feature,
it's just that there are lots of strings attached.
-- 
Stefan Richter
-=====-==--- -=== =----
http://arcgraph.de/sr/



