MIME-Version: 1.0
Message-ID: <16478.29672.935942.91912@cargo.ozlabs.ibm.com>
From: Paul Mackerras <paulus@samba.org>
Subject: Re: oops in hpsbpkt_thread
In-Reply-To: <20040321140107.GX2255@phunnypharm.org>
References: <16477.34063.925279.380539@cargo.ozlabs.ibm.com>
	<20040321140107.GX2255@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 21 22:12:09 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Ben Collins writes:
> On Sun, Mar 21, 2004 at 11:05:35PM +1100, Paul Mackerras wrote:
> > I am getting oopses in hpsbpkt_thread when accessing a hard disk via
> > firewire.  The oops will usually happen within about 10 minutes if I
> > rsync some large directory trees to the hard disk.  The oops occurs at
> > line 1036 of drivers/ieee1394/ieee1394_core.c, which is the call to
> > complete_routine.  In the cases I have investigated, complete_routine
> > was 0x32, i.e. not NULL but not a valid pointer either.
> 
> Can you show me the full backtrace from the oops?

The trace was just hpsbpkt_thread called from kernel_thread.  Here is
the oops message, transcribed from a photo of the screen:

SMP NR_CPUS=2
NIP: D0000000001AE1D8 XER: 0000000020000000 LR: D0000000001AE1F0
REGS: c000000116143c50 TRAP: 0300  Not tainted  (2.6.5-rc1)
MSR: 9000000000001032 EE: 0 PR: 0 FP: 0 ME: 1 IR/DR: 11
DAR: 0000000000000032, DSISR: 0000000040000000
TASK: c000000119c08be0[1037] 'kphsbpkt' THREAD: c000000116140000 CPU: 1
GPR00: C0000000517ED480 C000000116143ED0 D00000000021C428 0000000000000000
GPR04: C00000000688BC00 0000000000000001 C000000000679580 0000000000000008
GPR08: C0000000517ED480 0000000000000032 C00000011615C020 D0000000001F57E0
GPR12: D0000000001BBEC0 C000000000492000 0000000000000000 0000000000000000
GPR16: 0000000000000000 0000000010016070 0000000000000000 0000000000000000
GPR20: 0000000000000001 C000000000490EC0 B000000000009032 D0000000001F57E0
GPR24: D0000000001F57F0 9000000000009032 0000000000100100 0000000000000000
GPR28: D0000000001F57E0 0000000000200200 D00000000021A3A8 C0000000517ED480
NIP [d0000000001ae1d8] .hpsbpkt_thread+0x108/0x18c [ieee1394]
LR [d0000000001ae1f0] .hpsbpkt_thread+0x120/0x18c [ieee1394]
Call Trace:
[c00000000001878c] .kernel_thread+0x4c/0x68

I disassembled the hpsbpkt_thread routine: the instruction at +0x108
is the start of the call to complete_routine(complete_data).  The
complete_routine pointer is in R9 at this state, and is 0x32.

Following this there was another oops in abort_timedouts with the
following call trace:

NIP [d0000000001ade80] .abort_timedouts+0xd4/0x240 [ieee1394]
Call Trace:
[c00000000005ba24] .run_timer_softirq+0x188/0x2b0
[c000000000055980] .do_softirq+0x184/0x18c
[c000000000014130] .do_IRQ+0x100/0x108
[c00000000000b02c] HardwareInterrupt_entry+0x14/0x18
[c0000000000124d8] .die+0xd8/0x178
[c000000000044b58] .bad_page_fault+0x60/0x68
[c000000000044878] .do_page_fault+0x178/0x3f8
[c00000000000ac10] stab_bolted_user_return+0x120/0x124
[d0000000001ae1f0] .hpsbpkt_thread+0x120/0x18c [ieee1394]
[c00000000001878c] .kernel_thread+0x4c/0x68

I don't consider this to be particularly significant; I presume
abort_timedouts() is basically hitting the same corrupted pointer as
hpsbpkt_thread did.

Paul.



