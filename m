Message-ID: <1618.10.0.0.66.1097181655.squirrel@10.0.0.66>
Subject: How to have a timeout of loop_iterate?
From: "Brian Wagener" <brian@forceconstant.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct  7 13:40:32 2004
Content-Type: text/plain;charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I see in the docs for .9 that there was a loop_iterate_timeout, but it is
not there anymore.  If it was removed, how can I achive this
functionality?  I need it because I am using ARM to read data recevied
from another firewire node which requires me to call loop_iterate
continuously so I can be notified when something is written.  But without
a timeout I cannot quit the application because loop_iterate will always
be blocking.
Thanks,
brian




