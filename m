Message-ID: <42F79CC9.7010800@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: another sync before 2.6.13?
References: <42F4B73B.2070107@s5r6.in-berlin.de> <20050807165035.GB26914@swissdisk.com>
In-Reply-To: <20050807165035.GB26914@swissdisk.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug  8 10:59:01 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Ben Collins <bcollins@debian.org>

Ben Collins wrote on 2005-08-07:
> Yeah, I'm hoping to have that done to send to Linus tomorrow.
> 
> Can you resend whatever patches you have outstanding (to me directly,
> since the list already has them). I recall atleast 2 that you needed
> integrated.
> 
> Thanks
> 
> On Sat, Aug 06, 2005 at 03:12:27PM +0200, Stefan Richter wrote:
> 
>>I think it would be nice to have all the latest fixes from our repo
>>in mainline before Linus' next release. Even the group of patches
>>that drop sbp2's RBC conversions should go in now IMO, although the
>>new sd_mod might not be as proven as our old code yet.

On afterthought, maybe the RBC related patches should be singled out
and only given to the -mm tree for yet another subrelease round.
Sd_mod could still trip badly over defective mode pages from buggy
firmwares as far as I can tell. (I will try to fix sd_mod or create
safeguards in sbp2 to protect sd_mod, but that will take time.)

The patches that came after the RBC stuff are independent from that
and would be good to have in Linus' release.
-- 
Stefan Richter
-=====-=-=-= =--- -=---
http://arcgraph.de/sr/



