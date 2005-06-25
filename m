Message-Id: <200506252152.j5PLqVMV012561@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
Subject: Re: [PATCH] nodemgr may miss changed ROM of a 1394-1995 device
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 25 14:53:06 2005
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> According to 1394a section 8.3.2.5.4, 1394-1995 devices show always
> a ROM generation of 0. Nodemgr mistakes that for a ROM that did not
> change upon last bus reset. Nodemgr should re-probe a device if
> busopt.generation == 0.

This seems to affect quite many devices, even ones that are supposed to
be 1394a-2000 compliant. So with this patch we get much more traffic due
to nodemgr_update_node().

But please evaluate the specification. Devices that comply to 1394a-2000
and may ever change their ROM must set a ROM generation of 0x2...0xf.
Devices that comply to 1394a-2000 and never change their ROM must set a
generation of 0x1. In case of generation == 0x0, we cannot assume that
the ROM did not change.

Here is my personal statistics:

$ for dir in /sys/bus/ieee1394/devices/*[0-9a-f]?;do cat $dir/guid_vendor_oui $dir/bus_options;done
DVICO Co., Ltd.
IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0) LSPD(2) MAX_REC(2048) MAX_ROM(0) CYC_CLK_ACC(255)
DVICO Co., Ltd.
IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0) LSPD(2) MAX_REC(2048) MAX_ROM(0) CYC_CLK_ACC(255)
DVICO Co., Ltd.
IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0) LSPD(2) MAX_REC(2048) MAX_ROM(0) CYC_CLK_ACC(255)
DVICO Co., Ltd.
IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0) LSPD(2) MAX_REC(2048) MAX_ROM(0) CYC_CLK_ACC(255)
AVLAB Technology, Inc.
IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(3) LSPD(3) MAX_REC(4096) MAX_ROM(2) CYC_CLK_ACC(100)
MacPower Peripherals, Ltd.
IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0) LSPD(0) MAX_REC(64) MAX_ROM(0) CYC_CLK_ACC(255)
MacPower Peripherals, Ltd.
IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0) LSPD(2) MAX_REC(64) MAX_ROM(0) CYC_CLK_ACC(255)
INITIO CORPORATION
IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0) LSPD(3) MAX_REC(4096) MAX_ROM(0) CYC_CLK_ACC(255)
SHUTTLE, INC.
IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(3) LSPD(2) MAX_REC(2048) MAX_ROM(2) CYC_CLK_ACC(100)
OXFORD SEMICONDUCTOR LTD.
IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0) LSPD(0) MAX_REC(64) MAX_ROM(0) CYC_CLK_ACC(255)
SYMBIOS LOGIC INC.
IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0) LSPD(2) MAX_REC(64) MAX_ROM(0) CYC_CLK_ACC(255)
VST TECHNOLOGIES, INC.
IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0) LSPD(0) MAX_REC(64) MAX_ROM(0) CYC_CLK_ACC(255)
ORANGE MICRO, INC.
IRMC(1) CMC(1) ISC(1) BMC(1) PMC(1) GEN(4) LSPD(2) MAX_REC(1024) MAX_ROM(0) CYC_CLK_ACC(0)

So only 3 out of 13 devices make use of the generation field. All of
these happen to be OHCI host adapter cards. The rest of the devices,
featuring GEN(0), are assorted SBP-2 devices. Very sad.

At least one of these devices, an OXUF922 based 3.5" enclosure made by
Macpower, is evidently affected by the problem: The bridge _does_ change
its ROM but nodemgr ignored that because busopt.generation was 0 and
stayed 0. http://marc.theaimsgroup.com/?t=111495952000003
-- 
Stefan Richter
-=====-=-=-= -==- ==--=
http://arcgraph.de/sr/




