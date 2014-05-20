Date: Wed, 21 May 2014 00:26:54 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: FW643
Message-ID: <20140521002654.5fff1109@kant>
In-Reply-To: <20140519232315.680065b4@kant>
References: <20140331172631.68a66781@stein> <20140519011029.1d61cb4b@kant>
	<20140519232315.680065b4@kant>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On May 19 Stefan Richter wrote:
> On May 19 Stefan Richter wrote:
> ["failed to read phy reg" during controller initialization]
> > All tests were done with all three ports of the card unconnected, on
> > kernel 3.14 AMD64 SMP PREEMPT HZ=100.
> > 
> > There were 66 successful boots versus 16 failed boots (4x of the reg 4
> > kind, 12x of the reg 1+5 kind).
> 
> Now I did again 82 reboots in total, with the patch below applied to the
> otherwise same kernel.
[shorter pause after raising LPS]
> 
> Result:  56 times success, 26 failed boots (12x of the reg 4 kind, 14x of
> the reg 1+5 kind).
> 
> This probably does not mean that the patch makes things worse; I guess it
> only means that the effect of the patch is either null or a magnitude
> below the noise floor.

On top of that, applied a patch which converted msleep(1) to uslee_range.
59x success, 23x fail (11x reg 4, 12x reg 1+5).
Patch is inlined below.

Then I dropped both patches and rebuilt the kernel with CONFIG_HZ=1000.
60x success, 22x fail (3x reg 4, 19x reg 1+5).
---
 drivers/firewire/ohci.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -583,7 +583,7 @@ static int read_phy_reg(struct fw_ohci *
 		 * only when the link/PHY interface is busy.
 		 */
 		if (i >= 3)
-			msleep(1);
+			usleep_range(1000, 1200);
 	}
 	ohci_err(ohci, "failed to read phy reg %d\n", addr);
 	dump_stack();
@@ -606,7 +606,7 @@ static int write_phy_reg(const struct fw
 			return 0;
 
 		if (i >= 3)
-			msleep(1);
+			usleep_range(1000, 1200);
 	}
 	ohci_err(ohci, "failed to write phy reg %d, val %u\n", addr, val);
 	dump_stack();
@@ -2195,7 +2195,7 @@ static int software_reset(struct fw_ohci
 		if (!(val & OHCI1394_HCControl_softReset))
 			return 0;
 
-		msleep(1);
+		usleep_range(1000, 1200);
 	}
 
 	return -EBUSY;



-- 
Stefan Richter
-=====-====- -=-= =-=-=
http://arcgraph.de/sr/



