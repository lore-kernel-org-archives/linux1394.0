Subject: Re: [PROBLEM] ohci1394 oops under 2.6.3-rc2
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
In-Reply-To: <200402110612.15283.harisri@bigpond.com>
References: <200402110612.15283.harisri@bigpond.com>
Message-Id: <1076407816.933.4.camel@gaston>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 10 02:11:04 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Srihari Vijayaraghavan <harisri@bigpond.com>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 2004-02-11 at 06:12, Srihari Vijayaraghavan wrote:
> eth1: 100Mbps Full-duplex operation.
> ohci1394: $Rev: 1097 $ Ben Collins <bcollins@debian.org>
> ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[11]  MMIO=[e3006000-e30067ff]  
> Max Packet=[4096]
> Badness in kobject_get at lib/kobject.c:431

Same oops 100% reproduceable at boot on the G5 here

Haven't had time to investigate before leaving work.

Ben.




