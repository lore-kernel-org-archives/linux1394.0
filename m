Message-ID: <4486BD5F.3030104@s5r6.in-berlin.de>
Date: Wed, 07 Jun 2006 13:49:51 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: How to change default for 1394b to 400Mbps
References: <4485E9FC.4080900@raytheon.com>
	<4485FD32.6030905@s5r6.in-berlin.de>
	<44860A18.8010707@raytheon.com>
In-Reply-To: <44860A18.8010707@raytheon.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Robert Crocombe <rwcrocombe@RAYTHEON.COM>
Cc: linux1394-devel@lists.sourceforge.net

Robert Crocombe wrote:
> Actually, maybe it's a non-issue.  We're designing some hardware that 
> uses the Lynx link (TSB82AA2) but a phy (TSB41BA3A) that only supports 
> up to 400Mbps.  I thought that this earlier message mentioned that there 
> could be a problem in this situation (link/phy max speed are different).

The link being faster than the PHY is not a problem. (Link slower than
PHY would be a problem.) However since TSB41BA3A is a 1394b compliant
PHY, it will set the speed code field in its self ID packet to 3 ( =
"1394b PHY, speed is reported in PHY port register map"). An unpatched
Linux interprets that as S800.

>   I just need to ensure that if I plug:
> 
> 1) a PC using a Unibrain Fireboard 800 which has the TSB81BA3 phy (800Mbps)
> 2) into the new hardware that has the 400Mbps phy
> 
> That Linux understands to talk 400Mbps back and forth.  I know there's a 
> bunch of automatic/smart rate matching stuff that is supposed to keep 
> stuff sane, but in light of this earlier message, I wanted to make sure 
> all was copacetic.

The links and PHYs would work well together. But Linux wouldn't notice
that they negotiated S400(B) instead of S800. Linux would try to send
all asynchronous transmissions at S800. This would fail with an event
code of "missing ACK". You have to limit the speed artificially to S400
by hacking ieee1394_core.c _or_ you need to apply my patch. (The patch
corrects the speed to the maximum working value of S400 after
experiencing failures at S800. This is easier than to read the PHY port
registers.)

That said, it _might_ work without patch if the PC is only listening,
not transmitting.
-- 
Stefan Richter
-=====-=-==- -==- --===
http://arcgraph.de/sr/



