Message-ID: <3DD61898.4020902@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: Fix for hanging ohci driver
References: <3DD4FAD8.1030508@ict.tuwien.ac.at> <20021116045033.GB522@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 16 02:08:03 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Ben Collins wrote:
> Thanks for tracking this down! I redid the self-id interrupt handling in
> r667 based on your patch and comments. Can you try that rev and see if
> you can force (or not force) the old behavior you experienced?


Thanks. I will try it next week.

BTW: Your patch did not exactly, what your comment in the commit says. 
Your comment says, "we move the clearing of the clearing of the bus 
reset and enabling of the bus reset interrupt into the valid node-id 
block." But in fact you did not move the clearing of the event and the 
other stuff into the valid node-id block; instead you moved it into the 
  host->in_bus_reset block.
I am not sure, what you really intended to do, but you should probably 
check this.

Manfred




