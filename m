From: Blah <blah@tesco.net>
Subject: Re: 1394b
MIME-Version: 1.0
Message-Id: <20021108183118.LJCZ3351.mta2-svc.business.ntl.com@[10.137.101.72]>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov  8 10:32:04 2002
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Posting again as it didn't seem to get through :-(

> I'm not even sure that setting the bus up with a 1394b
> adapter is supposed to be _that_ transparent...

When I used the card with an OS that "didn't" support 1394b, I found that transactions were done at S800. There was a problem in that the ORB specified using S1600, 4 bytes at a time! With a little bit of hacking at the target end, S800 SBP2 transfers could occur for a disk with performance that exceeds anything  S400 could achieve. It suggests that there is not much difference between  a 1394 OCHI card and a 1394b OHCI card.





