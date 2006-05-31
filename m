Message-ID: <447DDFE8.4090104@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: performance optimisations (take 2)
References: <4467ACEB.1030603@joow.be>
In-Reply-To: <4467ACEB.1030603@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 31 11:29:02 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Pieter Palmers wrote on 2006-05-15:
> Another patch with performance related optimisations for you all to 
> check. When running 2 ISO streams (1TX, 1RX) in packet_per_buffer mode, 
> cpu usage drops from 6.5% to 4% with this patch.

If you are confident that this can be pushed to broader testing, it'd be 
nice if you brushed it up according to Documentation/CodingStyle and 
especially split it into a series of smaller, logically more or less 
independent patches. When you are doing so, perhaps add lkml to the 
recipients for more eyes to look at the code.
-- 
Stefan Richter
-=====-=-==- -=-= =====
http://arcgraph.de/sr/



