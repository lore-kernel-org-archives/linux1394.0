From: Olaf Hering <olh@suse.de>
Subject: Re: [PROBLEM] ohci1394 oops under 2.6.3-rc2
Message-ID: <20040210185546.GA32698@suse.de>
References: <200402110612.15283.harisri@bigpond.com> <1076407816.933.4.camel@gaston> <20040210181657.GI24424@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20040210181657.GI24424@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 10 11:01:10 2004
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Benjamin Herrenschmidt <benh@kernel.crashing.org>, Srihari Vijayaraghavan <harisri@bigpond.com>, linux1394-devel@lists.sourceforge.net

 On Tue, Feb 10, Ben Collins wrote:

> On Tue, Feb 10, 2004 at 09:10:16PM +1100, Benjamin Herrenschmidt wrote:
> > On Wed, 2004-02-11 at 06:12, Srihari Vijayaraghavan wrote:
> > > eth1: 100Mbps Full-duplex operation.
> > > ohci1394: $Rev: 1097 $ Ben Collins <bcollins@debian.org>
> > > ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[11]  MMIO=[e3006000-e30067ff]  
> > > Max Packet=[4096]
> > > Badness in kobject_get at lib/kobject.c:431
> > 
> > Same oops 100% reproduceable at boot on the G5 here
> > 
> > Haven't had time to investigate before leaving work.
> 
> I haven't been able to reproduce this damn problem at all, and nothing
> changed in nodemgr.c between the time it showed up and when people
> report it was working.

It does not happen in rc1, but in rc2. The incremental patch doesnt show
anything obvious. Was the pci and base stuff in -mm tree? I will check
if that might be the culprit.

-- 
USB is for mice, FireWire is for men!

sUse lINUX ag, nÜRNBERG



