Message-Id: <200402150214.i1F2Ej37027499@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: acks not checked in sbp2
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 14 18:18:08 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

There are 4 occurrences of hpsb_node_write() calls without check
of the return value in sbp2.c. Won't we miss some -EBUSY and
-EAGAIN here? Therefore a login query request, login request,
logout request, or reconnect request won't be retried if the
target's transaction layer signals that the transaction should be
retried.

Or am I missing something? I don't know if SBP-2 targets would
ever return acks of the "don't disturb me now, try again later"
kind. However as long as there is no spec indicating otherwise we
should be prepared for that. I suspect numerous avoidable "login
timed out"s or "reconnect timed out"s could be caused by the sbp2
driver's unability to retry.

Similarly, sbp2_agent_reset() does not differentiate between the
various possible return codes and hence won't retry if it could.
Although I don't know if that is of any importance.
-- 
Stefan Richter
-=====-=-=-- --=- -====
http://arcgraph.de/sr/




