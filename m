Message-ID: <1068562539.3fb0f86b6e893@webmail.netregistry.net>
From: Dmitri Katchalov <dmitrik@users.sourceforge.net>
Subject: hl_drivers_lock and CONFIG_PREEMPT
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 11 06:56:13 2003
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Greetings,

I've tracked down the "sleeping in invalid context" issue
I reported earlier to the usage of hl_drivers_lock in 
highlevel.c

Apparently a number of functions that can sleep 
(such as kernel_thread() in nodemgr_add_host() etc.)
are called while this lock is held.

It does not look like a serious problem to me 
as the lock is practially never contested but 
my 2.6.0 kernel compiled with SMP and PREEMPT 
keeps reminding me about it by flooding my log 
files. Unfortunately I don't have a good solution 
to offer at this point.

Also please disregard my other message about 
"resource temporarily unavailable" issue. It turned 
out to be a hardware problem. Front panel connector 
was wired incorrectly and it was flooding the bus 
with bus resets for as long as device stayed plugged 
in. Took me a week to figure this out, but I learned 
a great deal about 1394 :)

Regards,
Dmitri





