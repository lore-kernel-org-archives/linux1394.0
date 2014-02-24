Message-ID: <530B61D1.3070402@hurleysoftware.com>
Date: Mon, 24 Feb 2014 10:14:25 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: read_phy_reg failures
References: <20140131183504.GC3312@redhat.com>
	<1392663971-4379-1-git-send-email-peter@hurleysoftware.com>
	<20140221212146.GB25817@redhat.com>
In-Reply-To: <20140221212146.GB25817@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Hi Jay,

On 02/21/2014 04:21 PM, Jay Fenlason wrote:
> I tried your tracing patch on one of the problematic machines.  Of the
> four times I insmoded firewire-ohci.ko, two produced huge numbers of
> tracebacks, and two didn't.  Afterward, the /sys/kernel/debug/tracing/trace
> file contained:
>            insmod-11691 [009] ....   395.340585: : firewire_ohci 0000:09:05.0: Reset loop count: 0
>            insmod-11691 [009] ....   395.341779: : firewire_ohci 0000:09:05.0: LPS de-asserted 1x
>            insmod-11691 [009] ....   395.341788: : firewire_ohci 0000:09:05.0: HCControl: 000c0000
>            insmod-11691 [009] ....   395.341790: : firewire_ohci 0000:09:05.0: PhyControl: 00000000
>            insmod-11701 [008] ....   523.316801: ohci_enable: firewire_ohci 0000:09:05.0: Reset loop count: 0
>            insmod-11701 [001] ....   523.317931: ohci_enable: firewire_ohci 0000:09:05.0: LPS de-asserted 1x
>            insmod-11701 [001] ....   523.317940: ohci_enable: firewire_ohci 0000:09:05.0: HCControl: 000c0000
>            insmod-11701 [001] ....   523.317942: ohci_enable: firewire_ohci 0000:09:05.0: PhyControl: 05100540
>            insmod-11706 [012] ....   538.098864: : firewire_ohci 0000:09:05.0: Reset loop count: 0
>            insmod-11706 [012] ....   538.100254: : firewire_ohci 0000:09:05.0: LPS de-asserted 1x
>            insmod-11706 [012] ....   538.100263: : firewire_ohci 0000:09:05.0: HCControl: 000c0000
>            insmod-11706 [012] ....   538.100265: : firewire_ohci 0000:09:05.0: PhyControl: 05100540
>            insmod-11711 [013] ....   543.968985: ohci_enable: firewire_ohci 0000:09:05.0: Reset loop count: 0
>            insmod-11711 [013] ....   543.970199: ohci_enable: firewire_ohci 0000:09:05.0: LPS de-asserted 1x
>            insmod-11711 [013] ....   543.970208: ohci_enable: firewire_ohci 0000:09:05.0: HCControl: 000c0000
>            insmod-11711 [013] ....   543.970210: ohci_enable: firewire_ohci 0000:09:05.0: PhyControl: 00000000
>
> The first and fourth tries were the ones that failed.  The first traceback begins:
> Feb 21 15:49:35 hp-z620-01 kernel: [  395.341793] firewire_ohci 0000:09:05.0: phy reg select readback 0 != 4
> Feb 21 15:49:35 hp-z620-01 kernel: [  395.348310] CPU: 9 PID: 11691 Comm: insmod Tainted: GF          O--------------   3.10.0-89.el7.x86_64 #1
> Feb 21 15:49:35 hp-z620-01 kernel: firewire_ohci 0000:09:05.0: phy reg select readback 0 != 4
> Feb 21 15:49:35 hp-z620-01 kernel: CPU: 9 PID: 11691 Comm: insmod Tainted: GF          O--------------   3.10.0-89.el7.x86_64 #1
>
> All the others begin with
> Feb 21 15:49:35 hp-z620-01 kernel: [  395.554669] firewire_ohci 0000:09:05.0: phy reg select readback 5 != 4
> Feb 21 15:49:35 hp-z620-01 kernel: [<ffffffff815d03d9>] system_call_fastpath+0x16/0x1b
> Feb 21 15:49:35 hp-z620-01 kernel: firewire_ohci 0000:09:05.0: phy reg select readback 5 != 4
> Feb 21 15:49:35 hp-z620-01 kernel: CPU: 9 PID: 11691 Comm: insmod Tainted: GF          O--------------   3.10.0-89.el7.x86_64 #1
> Feb 21 15:49:35 hp-z620-01 kernel: [  395.561182] CPU: 9 PID: 11691 Comm: insmod Tainted: GF          O--------------   3.10.0-89.el7.x86_64 #1
>
> I hope this information is useful for telling what's really going on.

Yes, very helpful. [ In fact, it'd be great if I could get data for
other hardware with this test patch from other community members :) ]

 From the trace, I realized that msleep(1) is highly variable since
it's tied to scheduler ticks (as documented in
Documentation/timers/timers-howto.txt).

So in my earlier testing leading up to
commit bd972688eb2404239a8f1255db26b0bb6b604686,
'firewire: ohci: Fix 'failed to read phy reg' on FW643 rev8'
I mistakenly concluded that 1ms was sufficient delay on
an FW323 for the PHY to become enabled (because msleep(1) for
many of my machines is much longer than 1ms since I don't
use CONFIG_HZ=1000).

Now that the software reset is timed properly (> 1.2us and < 25us
and the PHY is not being powered off), I'm not getting FW643e PHY
access failures when using 10+ms delays after enabling LPS.
10+ms (accurately measured) should be the minimum wait after
enabling LPS.

I still have more matrix testing to do with the FW643e, FW323 & old TI
[cold boot, warm boot, resume, ports connected/not connected, etc].
I should be finished with those tests today.

Regards,
Peter Hurley



