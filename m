Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <42C2F7EB.8060307@s5r6.in-berlin.de>
References: <da3d89879b3b5f04d34a1835fd51035f@key.net> <42C2F7EB.8060307@s5r6.in-berlin.de>
Message-Id: <3a17a06345d1cf5bfa7a2970c3607c4c@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: Bus Manager
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 29 13:38:48 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Jun 29, 2005, at 12:35, Stefan Richter wrote:

>
> The ieee1394 base driver maintains a topology map in each host's CSRs. 
> Gscanbus reads this map from the local node. The address and format of 
> the topology map are standardized by IEEE 1394. The spec demands only 
> bus manager capable nodes to provide the map. Linux, despite not 
> implementing bus manager, maintains the map anyway. It's sort of a 
> self ID buffer made public.

This has me curious. What exactly does "bus manager" provide? Let's say 
you have two linux boxen on your 1394 network, plus a bunch of other 
small devices which I don't believe provide this... what's it mean for 
your network?


> --
Travis Griggs
Objologist
"It had better be a pretty good meeting, to be better than no meeting
at all" -- Boyd K Packer


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm




