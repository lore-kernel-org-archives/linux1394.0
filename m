Subject: `kfree_skb passed an skb still on a list' still in -r1203 :-(
References: <20040405201350.24104.qmail@web80508.mail.yahoo.com>
	<20040405210926.GA1466@phunnypharm.org>
	<20040405212059.GC1466@phunnypharm.org>
	<orlll85v44.fsf@livre.redhat.lsd.ic.unicamp.br>
From: Alexandre Oliva <oliva@lsd.ic.unicamp.br>
In-Reply-To: <orlll85v44.fsf@livre.redhat.lsd.ic.unicamp.br>
Message-ID: <orlll6896q.fsf_-_@free.redhat.lsd.ic.unicamp.br>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr  8 14:14:15 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Dmitry Torokhov <dtor_core@ameritech.net>, linux1394-devel@lists.sourceforge.net

On Apr  7, 2004, Alexandre Oliva <oliva@lsd.ic.unicamp.br> wrote:

> On Apr  5, 2004, Ben Collins <bcollins@debian.org> wrote:
>>> +			dma_trm_tasklet((unsigned long d));
>> Of course this should be (unsigned long)d

> FWIW, I've been running -r1203 for over 24 hours without a single
> crash.

48+ hours on the laptop and no problems.  Moved the disks to the
desktop, and just a few hours later it fails with the same failure
mode as before :-(

Warning: kfree_skb passed an skb still on a list (from 00000000).
------------[ cut here ]------------
kernel BUG at net/core/skbuff.c:225!
invalid operand: 0000 [#1]
CPU:    0
EIP:    0060:[<02287d89>]    Not tainted
EFLAGS: 00010206   (2.6.4-1.305)
EIP is at __kfree_skb+0x19/0xe6
eax: 00000045   ebx: 1d62d780   ecx: 023b043c   edx: 0232f3f8
esi: 42908e80   edi: 00000246   ebp: 00000000   esp: 4146cfd0
ds: 007b   es: 007b   ss: 0068
Process khpsbpkt (pid: 15, threadinfo=4146c000 task=41f5cd00)
Stack: 0231921f 00000000 1d62d780 1d62d780 428c4aca 428c4a9b 00000000 00000000
       021071d9 00000000 00000000 00000000
Call Trace:
 [<428c4aca>] hpsbpkt_thread+0x2f/0x1a7 [ieee1394]
 [<428c4a9b>] hpsbpkt_thread+0x0/0x1a7 [ieee1394]
 [<021071d9>] kernel_thread_helper+0x5/0xb
Apr  8 17:47:58 free kernel:
Code: 0f 0b e1 00 e9 91 31 02 5b 58 8b 04 24 8b 58 2c 85 db 74 21


I've verified that it's really running the modules from revision 1203,
not left-overs from previous installs :-(

-- 
Alexandre Oliva             http://www.ic.unicamp.br/~oliva/
Red Hat Compiler Engineer   aoliva@{redhat.com, gcc.gnu.org}
Free Software Evangelist  oliva@{lsd.ic.unicamp.br, gnu.org}



