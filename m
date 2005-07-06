Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <3f59229ba87ffbcd66dfea40540b6af5@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: iso recv quit working :(
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  6 11:31:25 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Somewhere in trying to track changes to get to a stable version of 
Dan's fixes for the isoch xmit stuff, I think I went far with either 
the driver, and not far enough with the library, or vice versa. Because 
I'm getting "Resource temporarily unavailable" errors out 
loop_iterate(). Grok/google-ing around a little, I'm guessing this has 
something to do with the EAGAIN/EINVAL changes that were going on, and 
that I ended up astraddle of them somehow. I'm rebuilding with latest 
versions now in hopes it will go away.

Does my guess as to why recv's quit working sound reasonable though? 
xmit is working fine.

--
Travis Griggs
Objologist
One man's blue plane is another man's pink plane.


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm




