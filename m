From: Andrew Morton <akpm@osdl.org>
Subject: Fw: 2.6.5-rc3 panic - hpsb_packet_sent
Message-Id: <20040330132938.722fb276.akpm@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 30 13:28:58 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


Begin forwarded message:

Date: Tue, 30 Mar 2004 13:26:41 +0100
From: Robert Gadsdon <robert@rgadsdon2.giointernet.co.uk>
To: linux kernel <linux-kernel@vger.kernel.org>
Subject: 2.6.5-rc3 panic - hpsb_packet_sent


When updatedb accesses the first ieee1394 disk:
(output ocr'ed and transcribed...)
  -----------------------------------------------------------
PREEMPT SMP
CPU: 0
EIP:	0060:[<f8a0fa27>]	Not tainted
EFLAGS: 00010047 (2.6.5-rc3)
EIP is at hpsb_packet_sent+0x27/0x90 [ieee1394]
eax: 00100100 ebx: f2bf8000 ecx: db550ec0 edx: 00200200
esi: 00000001 edi: db550ec0 ebp: f2bfa078 esp: c042df14
ds: 007b es: 007b ss: 0068
Process swapper (pid: 0, threadinfo=c042c000 task=c03a9160)
Stack: f2bfa1bc f89329e8 f2bf8000 db550ec0 00000001 f2df2080 f2bfa1e8 
00000292
        f2bfa1fc 00000000 c042c000 c045b5d8 c0127df3 f2bfa1bc 00000001 
c042a028
        0000000a 00000046 c0127b27 c042a028 c042c000 c042c000 00000009 
00000020
Call Trace:
  [<f89329e8>] dma_trm_tasklet+0xa8/0x1b0 [ohci1394]
  [<c0127df3>] tasklet_action+0x73/0xe0
  [<c0127b27>] do_softirq +0xc7/0xd0
  [<c010b84b>] do_IRQ+0x13b/0x1a0
  [<c0109928>] common_interrupt+0x10/0x20
  [<c0106970>] default_idle+0x0/0x40
  [<c011007b>] get_cmos_time+0xfb/0x210
  [<c010699c>] default_ldle+0x2c/0x40
  [<c0106a2b>] cpu_idle+0x3b/0x50
  [<c042e4c0>] unknown_bootoption+0x0/0x120
  [<c042e95b>] start_kernel+0x1bb/0x218
  [<c042e4c0>] unknown_bootoption+0x0/0x120

Code: 89 50 04 89 02 c7 41 04 00 02 20 00 c7 01 00 01 10 00 c6 41
  <0>Kernel panic: Fatal exception in interrupt
In Interrupt handler - not syncing
-----------------------------------------------------------

Similar problem occurred with 2.6.4 and 2.6.5-rc1/2


Robert Gadsdon
-
To unsubscribe from this list: send the line "unsubscribe linux-kernel" in
the body of a message to majordomo@vger.kernel.org
More majordomo info at  http://vger.kernel.org/majordomo-info.html
Please read the FAQ at  http://www.tux.org/lkml/



