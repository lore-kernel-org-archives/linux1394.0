Message-ID: <40A90180.1010507@key.net>
From: Travis Griggs <tgriggs@key.net>
MIME-Version: 1.0
Subject: CycleTime.cycleSeconds
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 17 12:20:05 2004
Content-Type: text/plain;
	charset="us-ascii";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

We do some time related processing between recieve and xmit streams. In 
the past, they've all been subsecond gaps, so the cycle counter. But now 
I've got a set that needs slightly longer than a second. I'm wading 
around in ohci1394.c, I can see where it masks out the lower 13 bits to 
get the CycleTime.cycleCount. One way seems to just comment that out, 
and then write my code which uses libraw to mask the two pieces of the 
cycle back apart.

A more general approach might be to add yet another variable to the 
callback. Getting this integrated back in would probably be prohibitive 
since it would break backwards compatibility. Also, I'm not sure what 
the pcilynx stuff provides for cycleSeconds.

I *could* just keep my own counter in my program, incrementing it each 
time the cycleCount rolls. What I don't like about this, is having to 
get the recieve and xmit threads working on the same time base and if I 
drop packets, I've got to basically rematch the two.

Any thoughts?

-- 
Travis Griggs
Objologist
Key Technology
Achille's Heel?!?! What about "Goliath's Forehead"

-----------------------------------------
This email message is intended only for the addressee(s) and contains
information that may be confidential to and/or copyrighted by Key
Technology.  If you are not the intended recipient, please notify the
sender by reply email and immediately delete this email.  Use, disclosure
or reproduction of this email by anyone other than the intended
recipient(s) is strictly prohibited.  Any views expressed in the email are
those of the individual sender unless the sender expressly states them to
be the views of Key Technology.  No representation is made that this email
or any attachments are free of viruses.  Virus scanning is recommended and
is the responsibility of the recipient.




