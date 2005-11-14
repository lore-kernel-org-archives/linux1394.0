Message-ID: <4378F688.5000405@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fw: [PPC] 2.6.14.1: Loading FireWire disk fails. Fix: "modprobe
 ieee1394 disable_irm=1"
References: <20051113235642.37d64de1.akpm@osdl.org>
In-Reply-To: <20051113235642.37d64de1.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 14 12:45:04 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Wolfgang Pfeiffer <roto@gmx.net>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net, debian-powerpc@lists.debian.org

Andrew Morton wrote:
> Begin forwarded message:
> Date: Sun, 13 Nov 2005 19:14:01 +0100
> From: Wolfgang Pfeiffer <roto@gmx.net>
[...]
> Without the mentioned workaround: Firewire dead-ends on 2.6.14.1.
> 
> Works as expected on 2.6.12 without extra params for "modprobe ieee1394"

Disturbingly, Linux 2.6.14 contains a patch with my name on it which 
lets quite a large number of devices work without disable_irm=1, while 
these devices required that parameter under earlier kernels.

> Here's how loading the FW disk fails on 2.6.14.1 without the
> "disable_irm=1" parameter, IIRC: 
[...]
> Nov 13 14:39:13 debby kernel: [   38.741714] ieee1394: Error parsing configrom for node 0-00:1023
> Nov 13 14:39:13 debby kernel: [   38.757533] ieee1394: Host added: ID:BUS[0-02:1023]  GUID[000393fffecde4c4]
> Nov 13 14:39:13 debby kernel: [   39.043579] eth1394: $Rev: 1312 $ Ben Collins <bcollins@debian.org>
> Nov 13 14:39:13 debby kernel: [   39.054433] eth1394: eth1: IEEE-1394 IPv4 over 1394 Ethernet (fw-host0)
[...]
> or when plugging in (I think it was in, not out ... not being sure tho')
> the firewire disk;
> 
> Nov 13 15:00:44 debby kernel: [ 1348.826766] ieee1394: Error parsing configrom for node 0-00:1023
> Nov 13 15:00:44 debby kernel: [ 1348.827140] ieee1394: Node changed: 0-00:1023 -> 0-02:1023

It was plugged in.

Strange. The local node is already root node here, which means that 
there is really no difference in the driver's behaviour with and without 
disable_irm=1 and under 2.6.12 or 2.6.14 respectively, AFAICS. Except 
that there is a small, harmless, and fully standards compliant PHY 
packet sent if IRM is enabled.

Wolfgang, could you configure the 1394 drivers for "Excessive debugging 
output" and send syslogs of sessions with and without disable_irm=1? 
Such logs tend to be big, so you should put them on a web or FTP site 
or, as last resort, send them to me off list.

Also, please remove the above mentioned patch from Linux 2.6.14.1 and 
see if it works like 2.6.12 again: 
ftp://ftp.kernel.org/pub/linux/kernel/people/akpm/patches/2.6/2.6.14-rc2/2.6.14-rc2-mm2/broken-out/ieee1394-reorder-activities-after-bus-reset-fixes-device-detection.patch
I.e.
# cd linux-2.6.14.1
# patch -R -p1 < 
ieee1394-reorder-activities-after-bus-reset-fixes-device-detection.patch
# make modules modules_install

[...]
> This issue being ppc specific?

Most certainly not.
-- 
Stefan Richter
-=====-=-=-= =-== -===-
http://arcgraph.de/sr/



