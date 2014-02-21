Date: Fri, 21 Feb 2014 16:21:46 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: read_phy_reg failures
Message-ID: <20140221212146.GB25817@redhat.com>
References: <20140131183504.GC3312@redhat.com>
	<1392663971-4379-1-git-send-email-peter@hurleysoftware.com>
MIME-Version: 1.0
In-Reply-To: <1392663971-4379-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

I tried your tracing patch on one of the problematic machines.  Of the
four times I insmoded firewire-ohci.ko, two produced huge numbers of
tracebacks, and two didn't.  Afterward, the /sys/kernel/debug/tracing/trace
file contained:
          insmod-11691 [009] ....   395.340585: : firewire_ohci 0000:09:05.0: Reset loop count: 0
          insmod-11691 [009] ....   395.341779: : firewire_ohci 0000:09:05.0: LPS de-asserted 1x
          insmod-11691 [009] ....   395.341788: : firewire_ohci 0000:09:05.0: HCControl: 000c0000
          insmod-11691 [009] ....   395.341790: : firewire_ohci 0000:09:05.0: PhyControl: 00000000
          insmod-11701 [008] ....   523.316801: ohci_enable: firewire_ohci 0000:09:05.0: Reset loop count: 0
          insmod-11701 [001] ....   523.317931: ohci_enable: firewire_ohci 0000:09:05.0: LPS de-asserted 1x
          insmod-11701 [001] ....   523.317940: ohci_enable: firewire_ohci 0000:09:05.0: HCControl: 000c0000
          insmod-11701 [001] ....   523.317942: ohci_enable: firewire_ohci 0000:09:05.0: PhyControl: 05100540
          insmod-11706 [012] ....   538.098864: : firewire_ohci 0000:09:05.0: Reset loop count: 0
          insmod-11706 [012] ....   538.100254: : firewire_ohci 0000:09:05.0: LPS de-asserted 1x
          insmod-11706 [012] ....   538.100263: : firewire_ohci 0000:09:05.0: HCControl: 000c0000
          insmod-11706 [012] ....   538.100265: : firewire_ohci 0000:09:05.0: PhyControl: 05100540
          insmod-11711 [013] ....   543.968985: ohci_enable: firewire_ohci 0000:09:05.0: Reset loop count: 0
          insmod-11711 [013] ....   543.970199: ohci_enable: firewire_ohci 0000:09:05.0: LPS de-asserted 1x
          insmod-11711 [013] ....   543.970208: ohci_enable: firewire_ohci 0000:09:05.0: HCControl: 000c0000
          insmod-11711 [013] ....   543.970210: ohci_enable: firewire_ohci 0000:09:05.0: PhyControl: 00000000

The first and fourth tries were the ones that failed.  The first traceback begins:
Feb 21 15:49:35 hp-z620-01 kernel: [  395.341793] firewire_ohci 0000:09:05.0: phy reg select readback 0 != 4
Feb 21 15:49:35 hp-z620-01 kernel: [  395.348310] CPU: 9 PID: 11691 Comm: insmod Tainted: GF          O--------------   3.10.0-89.el7.x86_64 #1
Feb 21 15:49:35 hp-z620-01 kernel: firewire_ohci 0000:09:05.0: phy reg select readback 0 != 4
Feb 21 15:49:35 hp-z620-01 kernel: CPU: 9 PID: 11691 Comm: insmod Tainted: GF          O--------------   3.10.0-89.el7.x86_64 #1

All the others begin with
Feb 21 15:49:35 hp-z620-01 kernel: [  395.554669] firewire_ohci 0000:09:05.0: phy reg select readback 5 != 4
Feb 21 15:49:35 hp-z620-01 kernel: [<ffffffff815d03d9>] system_call_fastpath+0x16/0x1b
Feb 21 15:49:35 hp-z620-01 kernel: firewire_ohci 0000:09:05.0: phy reg select readback 5 != 4
Feb 21 15:49:35 hp-z620-01 kernel: CPU: 9 PID: 11691 Comm: insmod Tainted: GF          O--------------   3.10.0-89.el7.x86_64 #1
Feb 21 15:49:35 hp-z620-01 kernel: [  395.561182] CPU: 9 PID: 11691 Comm: insmod Tainted: GF          O--------------   3.10.0-89.el7.x86_64 #1

I hope this information is useful for telling what's really going on.

		-- JF



