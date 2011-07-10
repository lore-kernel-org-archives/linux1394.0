Message-ID: <4E19D7C2.3090401@bourrigaud.info>
Date: Sun, 10 Jul 2011 18:48:02 +0200
From: Joel bourrigaud <joel@bourrigaud.info>
MIME-Version: 1.0
Subject: Re: kernel Panic with 1394 ohci driver
References: <20110604002938.78c85881@stein>	<20110604010625.1a37638e@stein>	<4DEA697A.1090104@bourrigaud.info>	<20110612145303.2099aa81@stein>	<4DF4FF4F.4020607@bourrigaud.info>	<20110612210111.3e979131@stein>	<4DF528CF.50407@bourrigaud.info>
	<20110709235410.08004e5d@stein>
In-Reply-To: <20110709235410.08004e5d@stein>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?UTF-8?B?QmrDuHJuIEZvcmJvcmQ=?= <bforbord@broadpark.no>, linux1394-devel@lists.sf.net, Maxime Boulaire <maxime@boulaire.com>

Hello Stefan,

Good to hear that you have the same problem. The solution you propose is=20
OK for me and I understand that the fix will be probably very long to=20
come if any exist. Do not worry for me it is OK. My workaround works=20
very well.

Anyway thanks a lot for all you have done. I am very pleased to see the=20
work of linux community.
Joel


Le 09/07/2011 23:54, Stefan Richter a =C3=A9crit :
> Hi Joel and Bj=C3=B8rn,
>
> I now got a Pinnacle MovieBoard 12 myself.  When I load firewire-ohci and
> connect a device, a storm of interrupt messages floods the kernel log and
> the machine becomes unresponsive.  The messages mostly contain of
> repetitions of the following:
>
> Jul  9 23:06:35 stein firewire_ohci: Register access failure - please not=
ify linux1394-devel@lists.sf.net
> Jul  9 23:06:35 stein firewire_ohci: DMA context ATReq has stopped, error=
 code: ack_tardy
> Jul  9 23:06:35 stein firewire_ohci: DMA context ATRsp has stopped, error=
 code: ack_tardy
> Jul  9 23:06:35 stein firewire_ohci: DMA context ARReq has stopped, error=
 code: ack_tardy
> Jul  9 23:06:35 stein firewire_ohci: DMA context ARRsp has stopped, error=
 code: ack_tardy
> Jul  9 23:06:35 stein firewire_ohci: DMA context IT0 has stopped, error c=
ode: ack_tardy
> Jul  9 23:06:35 stein firewire_ohci: DMA context IT1 has stopped, error c=
ode: ack_tardy
> Jul  9 23:06:35 stein firewire_ohci: DMA context IT2 has stopped, error c=
ode: ack_tardy
> Jul  9 23:06:35 stein firewire_ohci: DMA context IT3 has stopped, error c=
ode: ack_tardy
> Jul  9 23:06:35 stein firewire_ohci: DMA context IR0 has stopped, error c=
ode: ack_tardy
> Jul  9 23:06:35 stein firewire_ohci: DMA context IR1 has stopped, error c=
ode: ack_tardy
> Jul  9 23:06:35 stein firewire_ohci: DMA context IR2 has stopped, error c=
ode: ack_tardy
> Jul  9 23:06:35 stein firewire_ohci: DMA context IR3 has stopped, error c=
ode: ack_tardy
>
> When I load firewire-ohci and leave the card alone, first the probe
> messages from firewire-ohci appear, but no initialization message from
> firewire-core:
> Jul  9 23:12:49 stein firewire_ohci 0000:0c:07.1: PCI INT A ->  GSI 21 (l=
evel, low) ->  IRQ 21
> Jul  9 23:12:49 stein firewire_ohci: Added fw-ohci device 0000:0c:07.1, O=
HCI v7f.fb, 4 IR + 4 IT contexts, quirks 0x0
>
> Then the kernel panics after a short while:
>
> Jul  9 23:13:36 stein firewire_ohci: Register access failure - please not=
ify linux1394-devel@lists.sf.net
> Jul  9 23:13:36 stein firewire_ohci: isochronous cycle too long
> Jul  9 23:13:36 stein firewire_ohci: DMA context ATReq has stopped, error=
 code: ack_tardy
> Jul  9 23:13:36 stein firewire_ohci: DMA context ATRsp has stopped, error=
 code: ack_tardy
> Jul  9 23:13:36 stein firewire_ohci: DMA context ARReq has stopped, error=
 code: ack_tardy
> Jul  9 23:13:36 stein firewire_ohci: DMA context ARRsp has stopped, error=
 code: ack_tardy
> Jul  9 23:13:36 stein firewire_ohci: DMA context IT0 has stopped, error c=
ode: ack_tardy
> Jul  9 23:13:36 stein firewire_ohci: DMA context IT1 has stopped, error c=
ode: ack_tardy
> Jul  9 23:13:36 stein firewire_ohci: DMA context IT2 has stopped, error c=
ode: ack_tardy
> Jul  9 23:13:36 stein firewire_ohci: DMA context IT3 has stopped, error c=
ode: ack_tardy
> Jul  9 23:13:36 stein firewire_ohci: DMA context IR0 has stopped, error c=
ode: ack_tardy
> Jul  9 23:13:36 stein firewire_ohci: DMA context IR1 has stopped, error c=
ode: ack_tardy
> Jul  9 23:13:36 stein firewire_ohci: DMA context IR2 has stopped, error c=
ode: ack_tardy
> Jul  9 23:13:36 stein firewire_ohci: DMA context IR3 has stopped, error c=
ode: ack_tardy
> Jul  9 23:13:36 stein firewire_ohci: inconsistent self IDs
> Jul  9 23:13:36 stein BUG: unable to handle kernel
> Jul  9 23:13:36 stein NULL pointer dereference
> Jul  9 23:13:36 stein at           (null)
> Jul  9 23:13:36 stein IP:
> Jul  9 23:13:36 stein [<           (null)>]           (null)
> Jul  9 23:13:36 stein PGD 2151bf067
> Jul  9 23:13:36 stein PUD 214926067
> Jul  9 23:13:36 stein PMD 0
> Jul  9 23:13:36 stein
> Jul  9 23:13:36 stein Oops: 0010 [#1]  PREEMPT SMP DEBUG_PAGEALLOC
> Jul  9 23:13:36 stein
> Jul  9 23:13:36 stein CPU 3
> Jul  9 23:13:36 stein
> Jul  9 23:13:36 stein Modules linked in:
> Jul  9 23:13:36 stein firewire_ohci
> Jul  9 23:13:36 stein firewire_core
> Jul  9 23:13:36 stein crc_itu_t
> Jul  9 23:13:36 stein netconsole
> Jul  9 23:13:36 stein cpufreq_ondemand
> [...]
> Jul  9 23:13:36 stein Pid: 0, comm: kworker/0:1 Not tainted 3.0.0-rc6 #10
> Jul  9 23:13:36 stein System manufacturer System Product Name
> Jul  9 23:13:36 stein /M3A78-EM
> Jul  9 23:13:36 stein
> Jul  9 23:13:36 stein RIP: 0010:[<0000000000000000>]
> Jul  9 23:13:36 stein [<           (null)>]           (null)
> Jul  9 23:13:36 stein RSP: 0018:ffff88021fd83ea8  EFLAGS: 00010286
> Jul  9 23:13:36 stein RAX: 00000000ffffffff RBX: ffff880214244940 RCX: 00=
00000000000007
> Jul  9 23:13:36 stein RDX: 0000000000001000 RSI: 0000000000000001 RDI: 00=
00000000000000
> Jul  9 23:13:36 stein RBP: ffff88021fd83ed0 R08: 00000000fffffc10 R09: ff=
ffffff81729c68
> Jul  9 23:13:36 stein R10: ffff88021fd83c90 R11: ffff88021e329048 R12: ff=
ff880214244948
> Jul  9 23:13:36 stein R13: ffff880214244a00 R14: 0000000000000001 R15: 00=
0000000000000a
> Jul  9 23:13:36 stein FS:  00007f40a61b0700(0000) GS:ffff88021fd80000(000=
0) knlGS:0000000000000000
> Jul  9 23:13:36 stein CS:  0010 DS: 0000 ES: 0000 CR0: 000000008005003b
> Jul  9 23:13:36 stein CR2: 0000000000000000 CR3: 00000002148bd000 CR4: 00=
000000000006e0
> Jul  9 23:13:36 stein DR0: 0000000000000000 DR1: 0000000000000000 DR2: 00=
00000000000000
> Jul  9 23:13:36 stein DR3: 0000000000000000 DR6: 00000000ffff0ff0 DR7: 00=
00000000000400
> Jul  9 23:13:36 stein Process kworker/0:1 (pid: 0, threadinfo ffff88021e1=
36000, task ffff88021e12ad00)
> Jul  9 23:13:36 stein Stack:
> Jul  9 23:13:36 stein ffffffff81037834
> Jul  9 23:13:36 stein 0000000000000046
> Jul  9 23:13:36 stein 0000000000000030
> Jul  9 23:13:36 stein ffff88021e137fd8
> Jul  9 23:13:36 stein
> Jul  9 23:13:36 stein 0000000000000102
> Jul  9 23:13:36 stein ffff88021fd83f30
> Jul  9 23:13:36 stein ffffffff81037d3a
> Jul  9 23:13:36 stein 0000000000000046
> Jul  9 23:13:36 stein
> Jul  9 23:13:36 stein 0000000000000006
> Jul  9 23:13:36 stein 0000000000000006
> Jul  9 23:13:36 stein 0000000381603d00
> Jul  9 23:13:36 stein 0000000000000015
> Jul  9 23:13:36 stein
> Jul  9 23:13:36 stein Call Trace:
> Jul  9 23:13:36 stein<IRQ>
> Jul  9 23:13:36 stein
> Jul  9 23:13:36 stein [<ffffffff81037834>] ? tasklet_action+0x82/0xd1
> Jul  9 23:13:36 stein [<ffffffff81037d3a>] __do_softirq+0x96/0x13b
> Jul  9 23:13:36 stein [<ffffffff813518cc>] call_softirq+0x1c/0x30
> Jul  9 23:13:36 stein [<ffffffff8100375c>] do_softirq+0x38/0x80
> Jul  9 23:13:36 stein [<ffffffff81037b02>] irq_exit+0x4e/0xa0
> Jul  9 23:13:36 stein [<ffffffff810030f6>] do_IRQ+0x97/0xae
> Jul  9 23:13:36 stein [<ffffffff81350253>] common_interrupt+0x13/0x13
> Jul  9 23:13:36 stein<EOI>
> Jul  9 23:13:36 stein
> Jul  9 23:13:36 stein [<ffffffff81056c1a>] ? tick_broadcast_oneshot_contr=
ol+0x5e/0x109
> Jul  9 23:13:36 stein [<ffffffff81008a90>] ? default_idle+0x33/0x57
> Jul  9 23:13:36 stein [<ffffffff81008a8e>] ? default_idle+0x31/0x57
> Jul  9 23:13:36 stein [<ffffffff81008bfc>] amd_e400_idle+0xca/0xf1
> Jul  9 23:13:36 stein [<ffffffff81001464>] cpu_idle+0x5c/0xa7
> Jul  9 23:13:36 stein [<ffffffff81349511>] start_secondary+0x1ad/0x1b2
> Jul  9 23:13:36 stein Code:
> Jul  9 23:13:36 stein Bad RIP value.
> Jul  9 23:13:36 stein
> Jul  9 23:13:36 stein RIP  [<           (null)>]           (null)
> Jul  9 23:13:36 stein RSP<ffff88021fd83ea8>
> Jul  9 23:13:36 stein CR2: 0000000000000000
> Jul  9 23:13:36 stein ---[ end trace 01573e58be623f92 ]---
> Jul  9 23:13:36 stein Kernel panic - not syncing: Fatal exception in inte=
rrupt
>
> This will certainly take a while to fix, if that's possible at all.
> Therefore I will submit a preliminary patch which simply prevents
> firewire-ohci from attaching itself to Pinnacle cards.  I.e. after
> that change, the FireWire part of the Pinnacle card will be off and
> inaccessible under Linux, but the kernel won't crash at least and
> firewire-ohci can still be loaded for another FireWire card, if
> there is one present in the system.



