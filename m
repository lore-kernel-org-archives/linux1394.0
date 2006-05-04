Message-ID: <445A412F.5070208@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ieee1394 system problem
References: <20060502025141.11218.qmail@web32814.mail.mud.yahoo.com>
In-Reply-To: <20060502025141.11218.qmail@web32814.mail.mud.yahoo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  4 12:28:14 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: k_ruml@yahoo.com
Cc: linux1394-devel@lists.sourceforge.net

Kevin Ruml wrote on 2006-05-02:
...
> Do you think (with the little info I've given)

The anamnesis you provided is quite precise and helpful.

> that a different ieee1394
> card (i.e. more recent) would solve the problem,

Yes, I believe that would help.

> and what I'm seeing is because of it being an older
> card (it's from about the year 2000)? 

The card is indeed an older version (VIA VT6306 rev 43) and may be 
buggy. The VT6306 is very common though and should work under Linux like 
all OHCI host controllers.

> New cards can be had
> for ~$10-$15, so not that big a deal.  I just find it
> strange that it suddenly started this as of a certain
> kernel version and hasn't worked properly since with
> any kernel.  And I figure any regression that may have
> happened would be better fixed if that's the case.

I agree. I will have a look at the diff from 2.4.20 to 2.4.21 at the 
weekend. Similar reports to yours have been posted in the past, 
therefore your identification of the version where it broke may turn out 
to be very valuable.
-- 
Stefan Richter
-=====-=-==- -=-= --=--
http://arcgraph.de/sr/



