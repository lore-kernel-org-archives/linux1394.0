Subject: Re: khpsbpkt: kfree_skb passed an skb still on a list
References: <orn066kygo.fsf@livre.redhat.lsd.ic.unicamp.br>
	<20040325031633.GN2255@phunnypharm.org>
	<or65clahs5.fsf@free.redhat.lsd.ic.unicamp.br>
From: Alexandre Oliva <oliva@lsd.ic.unicamp.br>
In-Reply-To: <or65clahs5.fsf@free.redhat.lsd.ic.unicamp.br>
Message-ID: <orfzbo3bwj.fsf@free.redhat.lsd.ic.unicamp.br>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 31 14:12:05 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 30, 2004, Alexandre Oliva <oliva@lsd.ic.unicamp.br> wrote:

> I thought of this because the two times I got the problem I described,
> it was after leaving the notebook on overnight, and I found the disks
> dead when I got up.

So today I got it while actively using the disks, while running kernel
builds on them, even.  So it's certainly not it.

Warning: kfree_skb passed an skb still on a list (from 00000000).
------------[ cut here ]------------
kernel BUG at net/core/skbuff.c:225!
invalid operand: 0000 [#1]
CPU:    0
EIP:    0060:[<02275129>]    Not tainted
EFLAGS: 00010206   (2.6.4-1.298)
EIP is at __kfree_skb+0x19/0xe6
eax: 00000045   ebx: 20026f34   ecx: 0239843c   edx: 0231a3f8
esi: 42908e80   edi: 00000206   ebp: 00000000   esp: 41469fd0
ds: 007b   es: 007b   ss: 0068
Process khpsbpkt (pid: 14, threadinfo=41469000 task=41fcb340)
Stack: 023040d1 00000000 20026f34 20026f34 428c4ade 428c4aa5 00000000 00000000
       021071d9 00000000 00000000 00000000
Call Trace:
 [<428c4ade>] hpsbpkt_thread+0x39/0x1b1 [ieee1394]
 [<428c4aa5>] hpsbpkt_thread+0x0/0x1b1 [ieee1394]
 [<021071d9>] kernel_thread_helper+0x5/0xb


Code: 0f 0b e1 00 9b 40 30 02 5b 58 8b 04 24 8b 58 2c 85 db 74 21

Very similar to the one I'd posted against FC2test2's
2.6.3-2.1.253.2.1, but this one was against FC2devel's 2.6.4-1.298,
that stands for 2.6.5-rc2-bk8 plus a few Red Hat-local patches.
ieee1394 modules were taken from ieee1394 SVN -r1193.

-- 
Alexandre Oliva             http://www.ic.unicamp.br/~oliva/
Red Hat Compiler Engineer   aoliva@{redhat.com, gcc.gnu.org}
Free Software Evangelist  oliva@{lsd.ic.unicamp.br, gnu.org}



