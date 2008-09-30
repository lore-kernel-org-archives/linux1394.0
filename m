Message-ID: <48E21009.3040001@s5r6.in-berlin.de>
Date: Tue, 30 Sep 2008 13:39:53 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: subject: bug-report: get no handle with libraw1394
References: <20080930102145.GA16635@till>
In-Reply-To: <20080930102145.GA16635@till>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Olaf Till wrote:
> I am seeing the following problem with libraw1394:
> 
> the following program failes to get a handle, output is 'error' and an
> errno of 14. BTW, 14 is EFAULT (bad address) on my system, which is
> probably not suitable,
[...]
> Sep 30 09:56:16 olaf kernel: ieee1394: raw1394: /dev/raw1394 device initialized
> Sep 30 09:56:23 olaf kernel: ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[193]  MMIO=[fb800000-fb8007ff]  Max Packet=[2048]  IR/IT contexts=[4/8]
> Sep 30 09:56:23 olaf kernel: video1394: Installed video1394 module
> Sep 30 09:56:24 olaf kernel: eth1394: eth1: IEEE-1394 IPv4 over 1394 Ethernet (fw-host0)

Seems incomplete.  Please post the output of
grep . /sys/bus/ieee1394/devices/*/*
-- 
Stefan Richter
-=====-==--- =--= ====-
http://arcgraph.de/sr/



