Message-ID: <43E204CC.6080506@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Raid5 over sbp2 : sbp2 command abort
References: <fd8d0180601300550k7316bb14t@mail.gmail.com>	 <43DE7053.1030706@s5r6.in-berlin.de>	 <17374.36482.175051.360224@cse.unsw.edu.au>	 <43DFABBA.50303@s5r6.in-berlin.de>	 <fd8d0180601312349i24a60ab1g@mail.gmail.com>	 <43E10EEB.1080400@s5r6.in-berlin.de> <fd8d0180602020036v349070e9w@mail.gmail.com>
In-Reply-To: <fd8d0180602020036v349070e9w@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb  2 05:06:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Francois Barre <francois.barre@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Francois Barre wrote:
> The question is : how logout/(re)login can alter performance of
> already-logged-in drives ?

Not at all. Reconnect or relogin is only a brief moment after bus reset, 
e.g. when another node joined the bus or left the bus. Of course no I/O 
from or to a disk is possible from start of a bus reset until successful 
reconnect or relogin, but bus resets do not happen during normal operation.
-- 
Stefan Richter
-=====-=-==- --=- ---=-



