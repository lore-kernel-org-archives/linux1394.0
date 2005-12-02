Message-ID: <43900307.7090703@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fw: [PPC] 2.6.14.1: Loading FireWire disk fails. Fix: "modprobe
 ieee1394 disable_irm=1"
References: <20051113235642.37d64de1.akpm@osdl.org> <438D652F.1060603@s5r6.in-berlin.de> <20051202000708.GE5526@conscoop.ottawa.on.ca> <4390022C.7010907@s5r6.in-berlin.de>
In-Reply-To: <4390022C.7010907@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec  2 00:19:02 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net, Andrew Morton <akpm@osdl.org>, Wolfgang Pfeiffer <roto@gmx.net>

I wrote:
> Jody McIntyre wrote:
>> I'd prefer not to do this unless absolutely necessary, in case we break
>> something else by doing it.

PS: My hope is we eventually get to a nodemgr which works without such 
gross workarounds like disable_irm.
-- 
Stefan Richter
-=====-=-=-= ==-- ---=-
http://arcgraph.de/sr/



