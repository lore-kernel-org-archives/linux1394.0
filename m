Message-ID: <4F9E9AF2.9080703@ladisch.de>
Date: Mon, 30 Apr 2012 16:00:18 +0200
From: Clemens Ladisch <clemens@ladisch.de>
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
	<4F936E74.8040102@canonical.com> <4F93E3CF.4050409@ladisch.de>
	<4F978FF1.1060609@canonical.com> <20120430105412.59db86aa@stein>
In-Reply-To: <20120430105412.59db86aa@stein>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Ayan George <ayan.george@canonical.com>, linux1394-devel@lists.sf.net, Ming Lei <ming.lei@canonical.com>, Anael <anael@free-h.org>

Stefan Richter wrote:
> If Windows does not have that problem, either O2Micro had Microsoft
> implement a specific workaround (unlikely) or different behavior of the
> Windows stack (there are even two different 1394 stacks from MS)
> incidentally causes the controller to work there.

The Windows stacks do not have O2Micro workarounds; neither do they
access the cycle timer during initialization IIRC.

I do not know if or when it becomes safe to access the cycle timer.

> I believe somebody mentioned that one other OS does not enable cycle start
> transmission if not necessary.

That's the new Windows stack.  The Unibrain stack may have such
an option, too.

> Such an optimization for asynchronous bandwidth may have the potential
> to get the O2Micro controller to behave too, given that the cycle
> timer is somehow involved.

I doubt this.  The O2Micro core was licensed from Zayante, so it does
most things 'by the book', so the cause of this error is likely to be
that the PHY's SCLK is actually (believed to be) missing.


When the computer boots up normally, the SCLK signal has been running
for many seconds, but when resuming, it has just been started.  So it's
possible that some PLL in the PHY or the link has not yet stabilized and
locked to the signal.  If so, this bug might be worked around by waiting
for a longer time after enabling LPS or cycleTimerEnable.

Ayan, please try the patch below.


Regards,
Clemens


--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -2313,6 +2313,8 @@ static int ohci_enable(struct fw_card *card,
 	reg_write(ohci, OHCI1394_LinkControlSet,
 		  OHCI1394_LinkControl_cycleTimerEnable |
 		  OHCI1394_LinkControl_cycleMaster);
+	flush_writes(ohci);
+	msleep(12345);

 	reg_write(ohci, OHCI1394_ATRetries,
 		  OHCI1394_MAX_AT_REQ_RETRIES |

