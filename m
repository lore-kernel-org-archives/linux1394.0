Subject: possible bug in hpsbpkt_thread
From: Ben Konrath <ben@bagu.org>
Message-Id: <1087188341.1787.15.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 13 21:46:13 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hi all,

I was doing some heavy I/O on my firewire drive when the ieee1394
connection bailed on me. Here is the output:

Warning: kfree_skb passed an skb still on a list (from c02a9443).
------------[ cut here ]------------
kernel BUG at net/core/skbuff.c:225!
invalid operand: 0000 [#1]
PREEMPT
CPU:    0
EIP:    0060:[__kfree_skb+173/190]    Not tainted
EFLAGS: 00010296   (2.6.6)
EIP is at __kfree_skb+0xad/0xbe
eax: 00000045   ebx: c04f9ca0   ecx: c04e5d9c   edx: c0422a58
esi: 00000000   edi: 00000000   ebp: 00000000   esp: c152dfd0
ds: 007b   es: 007b   ss: 0068
Process khpsbpkt (pid: 106, threadinfo=c152c000 task=c152f8f0)
Stack: c0408420 c02a9443 c9f39a00 c04630c0 c02a9443 ca757080 00000091
c02a93d1
       c010225d 00000000 00000000 00000000
Call Trace:
 [hpsbpkt_thread+114/136] hpsbpkt_thread+0x72/0x88
 [hpsbpkt_thread+114/136] hpsbpkt_thread+0x72/0x88
 [hpsbpkt_thread+0/136] hpsbpkt_thread+0x0/0x88
 [kernel_thread_helper+5/11] kernel_thread_helper+0x5/0xb

 Code: 0f 0b e1 00 e3 6d 40 c0 8b 54 24 14 e9 58 ff ff ff 56 53 83
 <3>ieee1394: sbp2: sbp2util_node_write_no_wait failed
 ieee1394: sbp2: sbp2util_node_write_no_wait failed






