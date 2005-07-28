Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <42E7C093.3040200@s5r6.in-berlin.de>
References: <6d00810f8ee44a616bd7c05c36056bb8@key.net> <42E7C093.3040200@s5r6.in-berlin.de>
Message-Id: <7f0a8b51d570ffe651834e2850a87166@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: Re: Topology Tool
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 28 10:38:14 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Jul 27, 2005, at 10:12, Stefan Richter wrote:

> Travis Griggs wrote:
> ...
>> which node is the one you're running the little program from. Is 
>> there a way to determine that? I have a hunch that it might be 
>> something to do with raw1394_get_local_id(). A simple printf of that 
>> value, revealed that if its in there, it's buried with some other 
>> bits.
>
> raw1394_get_local_id() should return the node ID of the local node.
>
> 	node ID = bus ID << 6 | phy ID
> 	phy ID = node ID & 0x3f

Cool. Thanks. Worked like a charm. Code dump to follow.

--
Travis Griggs
Objologist
"It had better be a pretty good meeting, to be better than no meeting
at all" -- Boyd K Packer


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm




