Message-ID: <438FFA46.705@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: add definitions for phy packet constants
References: <200511302343.jAUNhRno031967@einhorn.in-berlin.de> <20051201235056.GC5526@conscoop.ottawa.on.ca>
In-Reply-To: <20051201235056.GC5526@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec  1 23:42:01 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
> On Thu, Dec 01, 2005 at 12:42:41AM +0100, Stefan Richter wrote:
>>Introduce new macros related to phy packets and use them in ieee1394_core and
>>nodemgr.  Also, eliminate some code in hpsb_send_phy_config() which is provided
>>by hpsb_make_phypacket().
> 
> Applied.  In future, please keep separate things in separate patches.

They appeared to be related enough in nature (code cleanup without 
change of functionality) and scope (PHY packet handling by the core 
driver). :-)

> For now, I split the hpsb_send_phy_config() changes out myself.

OK, thanks.
-- 
Stefan Richter
-=====-=-=-= ==-- ---=-
http://arcgraph.de/sr/



