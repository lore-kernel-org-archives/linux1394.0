Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <f3cb67fb75f7331c3fe340244a181032@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: xmit isoch hangs
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 17 11:13:21 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I've been doing a bunch of testing with the latest 2.6.11.12 and most 
recent versions of both the driver and libraw. What I'm seeing is that 
from time to time, xmit over isoch hangs. Usually, a poll() call with a 
timeout catches the case where it's going to hang. It just times out. A 
variety of bandaids such as reseting the bus, or a sequence of 
stop/shutdown/init/start will often get it restarted. To make it worse 
though, I just had a case this morning where the poll passed, but then 
it hung/blocked indefinitely on the iterate. It's pretty frustrating, 
because sometimes it may take as long as 6 or 8 hours of heavy duty 
xmission before it stalls. The receive is known to be able to go days 
on end without problems. I'm curious what this might indicate to any of 
those more in the know about the guts of the driver.


I've got a firewire inspector device (really cool UI for seeing 
activity, windows only, would be really cool to have something like 
this for Linux). I've trapped the data before and after the reset 
occurs (which is timeout time after the hang). I can't see anything 
that indicates the bus going south leading up to the event. We're 
xmitting on channel 40, and suddenly, these packets just quit showing 
up. The multiple receive packets keep coming in just fine though.

--
Travis Griggs
Objologist
One man's blue plane is another man's pink plane.


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm




