From: Jim Radford <radford@indigita.com>
Subject: rmmod sbp2 hang
Message-ID: <20040630221836.GA17433@indigita.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 30 15:19:06 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm using 2.6.7 with ieee1394 svn r1230.  I'm seeing sbp2 hang in
driver_unregister on rmmod as the following output of sysreq-T shows.
Anyone else seeing this?

-Jim


rmmod         D C1407CA0     0 17336  13383                     (NOTLB)
d0719eec 00200086 00000000 c1407ca0 c1408600 cd93a320 dedeeda0 00000000
       d0719ec4 c0165d1a dffc5480 cd93a320 cd93a320 d0719ed8 c0166db2 00006432
       250a5bcb 00009444 c77903f0 c77905a0 e086fd2c c77903f0 c77903f0 d0719f20
Call Trace:
 [<c04c87a9>] rwsem_down_write_failed+0x87/0x172
 [<c02d010f>] .text.lock.bus+0xb4/0xd1
 [<c02d023b>] driver_unregister+0x14/0x2a
 [<e09c3b9e>] sbp2_module_exit+0x12/0x22 [sbp2]
 [<c012e716>] sys_delete_module+0x141/0x197
 [<c0105d73>] syscall_call+0x7/0xb




