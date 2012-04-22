Message-ID: <4F93E3CF.4050409@ladisch.de>
Date: Sun, 22 Apr 2012 12:56:15 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
References: <4F7ACD74.8000206@free-h.org>
	<20120406094945.3458772d@stein>	<CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>	<4F847673.6050709@free-h.org>
	<20120410220811.083f5e34@stein>	<20120410222509.441742aa@stein>
	<4F8D8AFC.2060904@free-h.org>	<20120417221519.3c80385d@stein>
	<4F8DD20E.1060005@canonical.com>	<20120417235524.2ab17063@stein>
	<4F8E8B7E.7010900@free-h.org>	<4F917B77.9000107@canonical.com>
	<20120420213847.473d651c@stein> <4F936E74.8040102@canonical.com>
In-Reply-To: <4F936E74.8040102@canonical.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Ayan George <ayan.george@canonical.com>
Cc: Ming Lei <ming.lei@canonical.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Anael <anael@free-h.org>, linux1394-devel@lists.sf.net

Ayan George wrote:
> On 04/20/2012 03:38 PM, Stefan Richter wrote:
>> LinkControlSet works, but IsochronousCycleTimer doesn't.  Perhaps we
>> should make this latter failure non-fatal.  It's not nice if the bus
>> time will be off, but (a) if the local node never actually becomes
>> cycle master or (b) if only protocols are used which don't a cycle
>> master --- such as SBP-2 like you are using, or IP-over-1394 ---, then
>> this failure won't matter.

The bus time is not actually required to have any specific relationship
with real time; IEEE-1394 does not define an epoch.

Furthermore, the controller's clock will drift relative to the computer's
clock and to the real time anyway.

> I experimented with making the IsochronousCycleTimer failures a soft
> error and this has the driver working for me without having to probe it
> while the cable is connected.

So I guess it's just the cycle timer that doesn't allow writes in certain
situations.

> Would it make sense to introduce a workaround for this as a quirk or
> parameter?

It would be possible to make this a quirk for O2-Micro controllers, but
with the patch below, it should work with the bus time not being off
more than 64 seconds.  If we do not want to pretend that our bus time is
real time, we could also drop the get_seconds() entirely.

Please try it out.


Regards,
Clemens


--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -2213,7 +2213,7 @@ static int ohci_enable(struct fw_card *card,
 {
 	struct fw_ohci *ohci = fw_ohci(card);
 	struct pci_dev *dev = to_pci_dev(card->device);
-	u32 lps, seconds, version, irqs;
+	u32 lps, version, irqs;
 	int i, ret;

 	if (software_reset(ohci)) {
@@ -2269,9 +2269,9 @@ static int ohci_enable(struct fw_card *card,
 		  (OHCI1394_MAX_PHYS_RESP_RETRIES << 8) |
 		  (200 << 16));

-	seconds = lower_32_bits(get_seconds());
-	reg_write(ohci, OHCI1394_IsochronousCycleTimer, seconds << 25);
-	ohci->bus_time = seconds & ~0x3f;
+	ohci->bus_time =
+		(lower_32_bits(get_seconds()) & ~0x7f) |
+		((reg_read(ohci, OHCI1394_IsochronousCycleTime) >> 25) & 0x40);

 	version = reg_read(ohci, OHCI1394_Version) & 0x00ff00ff;
 	if (version >= OHCI_VERSION_1_1) {

