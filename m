Subject: khpsbpkt: kfree_skb passed an skb still on a list
From: Alexandre Oliva <oliva@lsd.ic.unicamp.br>
Message-ID: <orn066kygo.fsf@livre.redhat.lsd.ic.unicamp.br>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 24 08:22:16 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I was using the ieee1394 code from kernel 2.6.3 on Fedora Core test
kernel 2.6.3-2.1.253.2.1 (that's 2.6.4-rc2-bk5 AFAICT), and everything
was working fine.  Per Ben Collin's request, I gave a newer version of
the SVN tree a try (since the ieee1394 code in 2.6.4-rc2-bk5 was
triggering a DMA problem he'd fixed).

I did, and it worked for almost a full day, but this morning it
crashed with this error:

Warning: kfree_skb passed an skb still on a list (from 00000000).
------------[ cut here ]------------
kernel BUG at net/core/skbuff.c:225!
invalid operand: 0000 [#1]
CPU:    0
EIP:    0060:[<0226dead>]    Not tainted
EFLAGS: 00010206   (2.6.3-2.1.253.2.1)
EIP is at __kfree_skb+0x19/0xe6
eax: 00000045   ebx: 1edf74ec   ecx: 02389fa0   edx: 0230d3f8
esi: 22903c20   edi: 00000246   ebp: 00000000   esp: 2150cfd0
ds: 007b   es: 007b   ss: 0068
Process khpsbpkt (pid: 14, threadinfo=2150c000 task=21603340)
Stack: 022f8553 00000000 1edf74ec 1edf74ec 228bfae4 228bfaab 00000000 00000000
       0210b1d9 00000000 00000000 00000000
Call Trace:
 [<228bfae4>] hpsbpkt_thread+0x39/0x1b1 [ieee1394]
 [<228bfaab>] hpsbpkt_thread+0x0/0x1b1 [ieee1394]
 [<0210b1d9>] kernel_thread_helper+0x5/0xb

Code: 0f 0b e1 00 1d 85 2f 02 5b 58 8b 04 24 8b 58 2c 85 db 74 21
 <3>ieee1394: sbp2: sbp2util_node_write_no_wait failed
ieee1394: sbp2: sbp2util_node_write_no_wait failed
last message repeated 16 times


I'd had a number of `aborting sbp2 command' error before, but those
don't appear to be critical.  After this failure, I got lots and lots
of other oopses, but I'm not posting them since I think this one is
the cause of all the others.  The kernel didn't crash, but I lost
access to the external disks after it.

-- 
Alexandre Oliva             http://www.ic.unicamp.br/~oliva/
Red Hat Compiler Engineer   aoliva@{redhat.com, gcc.gnu.org}
Free Software Evangelist  oliva@{lsd.ic.unicamp.br, gnu.org}



