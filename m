Message-ID: <41BA0C32.4030607@raytheon.com>
From: Robert Crocombe <rwcrocombe@raytheon.com>
MIME-Version: 1.0
Subject: Address Register Mapping
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 10 13:07:51 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I am looking for a way to simulate the behavior of a device while the 
hardware is under design.  Part of this is Firewire traffic.  From 
looking through the raw1394.[c,h] files, I see the various arm_* 
functions, which appear to provide this necessary functionality.  Before 
I go haring off into some odd direction, I would just like to confirm 
with more experienced developers that my understanding is correct: that 
I would be able to receive asynchronous commands directed to various 
addresses and respond with the data that the real device, were it 
present, would generate.

Thanks.

-- 
Robert Crocombe
rwcrocombe@raytheon.com




