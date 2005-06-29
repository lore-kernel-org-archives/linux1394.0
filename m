Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <da3d89879b3b5f04d34a1835fd51035f@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: tree views; /proc entries
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 29 10:44:25 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

There used to be this program called gscanbus. It was nice because it 
could show the topology of the bus. While the topology is not supposed 
to matter, I have seen cases where I suspect it does. The problem with 
gscanbus is that it appears to be pretty much a dead project. Also, it 
requires an X environment. I want to have a simple command line tool 
which shows the topology of the bus.

What APIs does one use to get that information?

Is this something that the driver(s) could do all by themselves with 
/proc info. It seems that with all the debugging going on with the 1394 
stuff, that a really rich set of /proc entries would be uber-handy. 
Being able to look at the ohci registers via a /proc entry when the 
darn things appear to have hung might be very enlightening.

--
Travis Griggs
Objologist
One man's blue plane is another man's pink plane.


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm




