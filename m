From: Stephen Hemminger <shemminger@osdl.org>
Subject: eth1394 hangs on module unload
Message-Id: <20040915143015.4a015b40@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 15 14:31:05 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

On my laptop, I tried doing 'rmmod eth1394' and it hangs.
It looks like it gets stuck on some semaphore (rtnl_lock?).
The eth1 interface was down and never used, so there can't be anyother
conflicts.

This is on 2.6.8.1



