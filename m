Date: Fri, 27 Apr 2012 22:35:04 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
Message-ID: <20120427223504.623b0a26@stein>
In-Reply-To: <4F936E74.8040102@canonical.com>
References: <4F7ACD74.8000206@free-h.org> <20120406094945.3458772d@stein>
	<CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>
	<4F847673.6050709@free-h.org> <20120410220811.083f5e34@stein>
	<20120410222509.441742aa@stein> <4F8D8AFC.2060904@free-h.org>
	<20120417221519.3c80385d@stein> <4F8DD20E.1060005@canonical.com>
	<20120417235524.2ab17063@stein> <4F8E8B7E.7010900@free-h.org>
	<4F917B77.9000107@canonical.com> <20120420213847.473d651c@stein>
	<4F936E74.8040102@canonical.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Ayan George <ayan.george@canonical.com>
Cc: Ming Lei <ming.lei@canonical.com>, linux1394-devel@lists.sf.net, Anael <anael@free-h.org>

On Apr 21 Ayan George wrote:
> I experimented with making the IsochronousCycleTimer failures a soft
> error and this has the driver working for me without having to probe it
> while the cable is connected.

Do you mean you can now boot (or modprobe) without any FireWire device
attached, then plug a device in later, and it works fully like expected?

And two other questions:

Can you reliably suspend and resume the laptop now, i.e. are the
presumably FireWire related hangs at suspend or resume (?) fixed now?

And what happens if you remove the QUIRK_NO_MSI flag for O2Micro
controllers?  Maybe this is not needed anymore, or never really was needed.

> The offending reg_rw_sclk() call is around line 2439 of ohci.c.  I
> attached a patch that enables this feature when you load the module with
> cycle_timer_hard_fail=0 as a parameter as a proof of concept.
> 
> Would it make sense to introduce a workaround for this as a quirk or
> parameter?

Well, let's see.  We have got regAccessFail reports for three controllers:

  - The Pinnacle MovieBoard's regAccessFail IRQs are now pretty much
    settled to be false alarms.  Those occasions had several undefined
    IRQ event bits set.  So this controller should for now be ignored in
    this discussion.

  - There was that one Texas Instruments PCIxx21 related report.  Perhaps
    this controller (incidentally a multi-function controller) has exactly
    the same quirk as the O2Micro controller, or perhaps it has an
    entirely different issue.  To find out, we need to work with someone
    who has got such a device and has found a way to trigger the event
    relatively frequently.

    I should ask again at the Red Hat bug tracker whether the person is
    still there and can test something for us.  Also, there seems to be
    one PCIxx21 owner in current discussions on the ffado-devel
    mailinglist, maybe I can ask him to try to reproduce the event and try
    a kernel driver patch...  But in any case, I don't think the next
    steps to get the O2Micro controller fixed depend on PCIxx21 related
    feedback.

  - The case of the O2Micro controller...  There are the three questions
    on top of this post.  Furthermore I wonder whether this particular
    controller benefits at all from the retry loop in reg_rw_sclk().
    Perhaps you have learned already something more about that with the
    sclk_retries module parameter from your debug patch?  To narrow that
    down, there should be another debug message added to reg_rw_sclk(),
    like the patch below.

    This goes on top of your patch; I have pushed both patches out to:

        git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git o2micro

    Ayan and maybe Anael, could you add this and see whether some more
    previously undetected regAccessFail events happen?

    Please also download this CycleTimer read test:
    http://user.in-berlin.de/~s5r6/linux1394/utils/test_cycle_time_v20100125.c
    and run this
      - without external device attached,
      - with external device attached
    when firewire-ohci was loaded.

    And of course please try multiple suspend--resume cycles.

Date: Fri, 27 Apr 2012 22:22:00 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: firewire: ohci: be noisy about temporary and final regAccessFail events

If the retry loop needs to be engaged but succeeds in the end, print
how many tries it took.

Also, if regAccessFail happened transiently or terminally, dump the stack
to see in which context the event happened.

Plus a trivial adjustment of a parameter variable.
---
 drivers/firewire/ohci.c |   37 +++++++++++++++++++++++++++++--------
 1 file changed, 29 insertions(+), 8 deletions(-)

--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -328,7 +328,7 @@ static const struct {
 static int param_quirks;
 module_param_named(quirks, param_quirks, int, 0644);
 
-static int param_cycle_timer_hard_fail = 1;
+static bool param_cycle_timer_hard_fail = true;
 module_param_named(cycle_timer_hard_fail, param_cycle_timer_hard_fail, bool, 0644);
 
 static int param_sclk_retries = 20;
@@ -578,8 +578,14 @@ static int reg_rw_sclk(struct fw_ohci *o
 		ret = check_reg_access_fail(ohci);
 		spin_unlock_irqrestore(&ohci->sclk_domain_reg_lock, flags);
 
-		if (ret != -EAGAIN)
-			return ret;
+		if (ret != -EAGAIN) {
+			if (i)
+				dev_notice(ohci->card.device,
+					   "reg_rw_sclk took %d %s retries to %s register 0x%03x\n",
+					   i, can_sleep ? "sleeping" : "busy",
+					   read ? "read" : "write", offset);
+			goto out;
+		}
 		if (i == param_sclk_retries)
 			break;
 		if (can_sleep)
@@ -587,6 +593,8 @@ static int reg_rw_sclk(struct fw_ohci *o
 	}
 	dev_err(ohci->card.device, "SClk is off, cannot %s register 0x%03x\n",
 		read ? "read" : "write", offset);
+ out:
+	dump_stack();
 
 	return ret;
 }
@@ -1632,7 +1640,7 @@ static void handle_local_lock(struct fw_
 			      struct fw_packet *packet, u32 csr)
 {
 	struct fw_packet response;
-	int tcode, length, ext_tcode, sel, try;
+	int tcode, length, ext_tcode, sel, try, err;
 	__be32 *payload, lock_old;
 	u32 lock_arg, lock_data, reg;
 	unsigned long flags;
@@ -1664,12 +1672,14 @@ static void handle_local_lock(struct fw_
 
 	for (try = 0; try < 20; try++) {
 		reg = reg_read(ohci, OHCI1394_CSRControl);
-		if (check_reg_access_fail(ohci))
+		err = check_reg_access_fail(ohci);
+		if (err)
 			break;
 
 		if (reg & OHCI1394_CSRControl_csrDone) {
 			lock_old = cpu_to_be32(reg_read(ohci, OHCI1394_CSRData));
-			if (check_reg_access_fail(ohci))
+			err = check_reg_access_fail(ohci);
+			if (err)
 				break;
 
 			fw_fill_response(&response, packet->header,
@@ -1678,8 +1688,13 @@ static void handle_local_lock(struct fw_
 			goto out_unlock;
 		}
 	}
-
-	dev_err(ohci->card.device, "swap not done (CSR lock timeout)\n");
+	if (err == -EAGAIN) {
+		dev_err(ohci->card.device,
+			"SClk is off, cannot read CSRControl or CSRData\n");
+		dump_stack();
+	} else {
+		dev_err(ohci->card.device, "swap not done (CSR lock timeout)\n");
+	}
 	fw_fill_response(&response, packet->header, RCODE_BUSY, NULL, 0);
 
  out_unlock:
@@ -1859,6 +1874,7 @@ static int get_cycle_time(struct fw_ohci
 			return ret;
 	}
 	dev_err(ohci->card.device, "SClk is off, cannot read cycle timer\n");
+	dump_stack();
 
 	return ret;
 }
@@ -3088,6 +3104,11 @@ static int set_multichannel_mask(struct
 	ret = check_reg_access_fail(ohci);
 	if (ret == 0)
 		ohci->mc_channels = channels;
+	if (ret == -EAGAIN) {
+		dev_err(ohci->card.device,
+			"SClk is off, cannot write IRMultiChanMask\n");
+		dump_stack();
+	}
 	spin_unlock_irqrestore(&ohci->sclk_domain_reg_lock, flags);
 
 	return ret;

-- 
Stefan Richter
-=====-===-- -=-- ==-==
http://arcgraph.de/sr/

