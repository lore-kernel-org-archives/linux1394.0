Message-ID: <4F936E74.8040102@canonical.com>
Date: Sat, 21 Apr 2012 22:35:32 -0400
From: Ayan George <ayan.george@canonical.com>
MIME-Version: 1.0
Subject: Re: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
References: <4F7ACD74.8000206@free-h.org> <20120406094945.3458772d@stein>
	<CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>
	<4F847673.6050709@free-h.org> <20120410220811.083f5e34@stein>
	<20120410222509.441742aa@stein> <4F8D8AFC.2060904@free-h.org>
	<20120417221519.3c80385d@stein> <4F8DD20E.1060005@canonical.com>
	<20120417235524.2ab17063@stein> <4F8E8B7E.7010900@free-h.org>
	<4F917B77.9000107@canonical.com> <20120420213847.473d651c@stein>
In-Reply-To: <20120420213847.473d651c@stein>
Content-Type: multipart/mixed; boundary="------------060305000106090908000102"
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Ming Lei <ming.lei@canonical.com>, linux1394-devel@lists.sf.net, Anael <anael@free-h.org>

This is a multi-part message in MIME format.
--------------060305000106090908000102
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 04/20/2012 03:38 PM, Stefan Richter wrote:
> LinkControlSet works, but IsochronousCycleTimer doesn't.  Perhaps we
> should make this latter failure non-fatal.  It's not nice if the bus
> time will be off, but (a) if the local node never actually becomes
> cycle master or (b) if only protocols are used which don't a cycle
> master --- such as SBP-2 like you are using, or IP-over-1394 ---, then
> this failure won't matter.
> 

I experimented with making the IsochronousCycleTimer failures a soft
error and this has the driver working for me without having to probe it
while the cable is connected.

The offending reg_rw_sclk() call is around line 2439 of ohci.c.  I
attached a patch that enables this feature when you load the module with
cycle_timer_hard_fail=0 as a parameter as a proof of concept.

Would it make sense to introduce a workaround for this as a quirk or
parameter?

-ayan

ps

Sorry for the long messages earlier.  I was hoping the moderators would
reject them. :(


--------------060305000106090908000102
Content-Type: text/x-patch;
 name="ohci_debugging.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="ohci_debugging.patch"

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index ffcc6c5..fbd6d13 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -325,6 +325,16 @@ static const struct {
 /* This overrides anything that was found in ohci_quirks[]. */
 static int param_quirks;
 module_param_named(quirks, param_quirks, int, 0644);
+
+static int param_cycle_timer_hard_fail = 1;
+module_param_named(cycle_timer_hard_fail, param_cycle_timer_hard_fail, bool, 0644);
+
+static int param_sclk_retries = 20;
+module_param_named(sclk_retries, param_sclk_retries, int, 0644);
+
+static unsigned param_sclk_sleep = 50;
+module_param_named(sclk_sleep, param_sclk_sleep, uint, 0644);
+
 MODULE_PARM_DESC(quirks, "Chip quirks (default = 0"
 	", nonatomic cycle timer = "	__stringify(QUIRK_CYCLE_TIMER)
 	", reset packet generation = "	__stringify(QUIRK_RESET_PACKET)
@@ -579,10 +589,10 @@ static int reg_rw_sclk(struct fw_ohci *ohci, int offset, u32 *data,
 
 		if (ret != -EAGAIN)
 			return ret;
-		if (i == 20)
+		if (i == param_sclk_retries)
 			break;
 		if (can_sleep)
-			msleep(50);
+			msleep(param_sclk_sleep);
 	}
 	dev_err(ohci->card.device, "SClk is off, cannot %s register 0x%03x\n",
 		read ? "read" : "write", offset);
@@ -2422,11 +2432,15 @@ static int ohci_enable(struct fw_card *card,
 		  OHCI1394_HCControl_noByteSwapData);
 
 	reg_write(ohci, OHCI1394_SelfIDBuffer, ohci->self_id_bus);
+
 	ret = reg_write_sclk_wait(ohci, OHCI1394_LinkControlSet,
 				  OHCI1394_LinkControl_cycleTimerEnable |
 				  OHCI1394_LinkControl_cycleMaster);
-	if (ret < 0)
-		return ret;
+	if (ret < 0) {
+		dev_err(card->device, "%s,%s(),%d: reg_write_sclk_wait() failed.\n", __FILE__, __func__, __LINE__);
+		if (param_cycle_timer_hard_fail)
+			return ret;
+	}	
 
 	reg_write(ohci, OHCI1394_ATRetries,
 		  OHCI1394_MAX_AT_REQ_RETRIES |
@@ -2438,8 +2452,12 @@ static int ohci_enable(struct fw_card *card,
 	ohci->bus_time = seconds & ~0x3f;
 	ret = reg_write_sclk_wait(ohci, OHCI1394_IsochronousCycleTimer,
 				  seconds << 25);
-	if (ret < 0)
-		return ret;
+
+	if (ret < 0) {
+		dev_err(card->device, "%s,%s(),%d: reg_write_sclk_wait() failed.\n", __FILE__, __func__, __LINE__);
+		if (param_cycle_timer_hard_fail)
+			return ret;
+	}	
 
 	version = reg_read(ohci, OHCI1394_Version) & 0x00ff00ff;
 	if (version >= OHCI_VERSION_1_1) {
@@ -2846,9 +2864,12 @@ static int ohci_write_csr(struct fw_card *card, int csr_offset, u32 value)
 	case CSR_CYCLE_TIME:
 		ret = reg_write_sclk_flush(ohci,
 				OHCI1394_IsochronousCycleTimer, value);
-		if (ret == 0)
+
+		if (ret == 0) {
+			dev_err(card->device, "%s,%s(),%d: reg_write_sclk_wait() failed.\n", __FILE__, __func__, __LINE__);
 			reg_write(ohci, OHCI1394_IntEventSet,
 				  OHCI1394_cycleInconsistent);
+		}
 		break;
 
 	case CSR_BUS_TIME:

--------------060305000106090908000102--

