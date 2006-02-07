Mime-Version: 1.0 (Apple Message framework v746.2)
Message-Id: <C6A2F678-D810-43B7-B00E-3FBBA7D43367@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: options for mlock/setscheduler
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  7 17:19:03 2006
Content-Type: text/plain;
	format="flowed";
	charset="US-ASCII";
	delsp="yes"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I have a .so library that is used to suck some data off the firewire  
bus. Just a short burst of data. Traditionally, we've just run the  
library linked into a large program running as user. I am trying to  
measure how much running unprivileged is making the transactions less  
than robust at time.

We have some dedicated/embedded code that does long running firewire  
processing. There we do the mlockall, and run all processes with  
SCHED_RR, 1+.

This library is for a quick UI data grab though. I'm trying to figure  
out the simplest way to bridge the two. I was toying with using sudo  
to run our UI so that the library when run, can flip its grab thread  
into SCHED_RR and mlock the buffer, and then when done sucking the  
data off, drop right back to normal. My concern is that who knows  
what else will change when running under sudo? Is there another way/ 
utility to skin this cat. It's like I want fine grained permissions  
that say "yes, this program is allowed to run one of its threads at  
realtime priority with memory locking."

I guess I could farm the "library" into a sort of service, where I  
use IPC, pass a shared memory block, tell some quiescent RT process  
that it's ok to fill it, wait for completion.. so on and so forth. I  
was hoping for something simpler....

Thanks for any thoughts/ideas how to solve this.

--
Travis Griggs
Objologist
"Every institution finally perishes by an excess of its own first  
principle." - Lord Acton




-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions
described at
http://www.key.net/disclaimer.htm




