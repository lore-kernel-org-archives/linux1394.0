Message-ID: <3E66EF5A.2040007@exavio.com.cn>
From: Peter Yao <peter@exavio.com.cn>
MIME-Version: 1.0
Subject: bug in nodemgr.c?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 22:50:11 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Downing nodemgr_serialize in function 
hpsb_release_unit_directory@nodemgr.c will deadlock kernel thread, 
because nodemgr_host_thread@nodemgr.c has already downed it. So maybe we 
should remove down/up(&nodemgr_serialize) pair in 
hpsb_release_unit_directory@nodemgr.c




