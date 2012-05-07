Date: Mon, 7 May 2012 15:23:20 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
Message-ID: <20120507152320.243de23c@stein>
In-Reply-To: <20120427223504.623b0a26@stein>
References: <4F7ACD74.8000206@free-h.org> <20120406094945.3458772d@stein>
	<CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>
	<4F847673.6050709@free-h.org> <20120410220811.083f5e34@stein>
	<20120410222509.441742aa@stein> <4F8D8AFC.2060904@free-h.org>
	<20120417221519.3c80385d@stein> <4F8DD20E.1060005@canonical.com>
	<20120417235524.2ab17063@stein> <4F8E8B7E.7010900@free-h.org>
	<4F917B77.9000107@canonical.com> <20120420213847.473d651c@stein>
	<4F936E74.8040102@canonical.com> <20120427223504.623b0a26@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net
Cc: Ayan George <ayan.george@canonical.com>, Lei <ming.lei@canonical.com>, Anael <anael@free-h.org>, Ming

On Apr 27 Stefan Richter wrote:
> On Apr 21 Ayan George wrote:
> > I experimented with making the IsochronousCycleTimer failures a soft
> > error and this has the driver working for me without having to probe it
> > while the cable is connected.
> 
> Do you mean you can now boot (or modprobe) without any FireWire device
> attached, then plug a device in later, and it works fully like expected?

On May 07 Ayan George wrote off-list:
| I have not tested directly after booting.  Only after booting and
| loading the module with the appropriate flags.

This should be the same, given that even an extremely long wait in the
probe (which Clemens had been testing you) did not get the SClk signal on.

I.e. devices are detected even if the driver was loaded before a device
was attached
  - if we access the CycleTimer in ohci_enable() but check for
    regAccessFail and clear it but otherwise ignore this error and proceed
    to bring up the controller,
*or*
  - if we avoid to access CycleTimer in ohci_enable() like in Clemens'
    patch from Friday, May 4?

In either case, we could come up with a minimum O2Micro specific
workaround that could be easily backmerged into 3.x.y -stable and
-longterm series.

We can then put the large patch across the driver subsystem which
implemented regAccessFail at each and every potentially affected register
read/write on hold and revive it later if a need arises.

> And two other questions:
> 
> Can you reliably suspend and resume the laptop now, i.e. are the
> presumably FireWire related hangs at suspend or resume (?) fixed now?

Ayan is still testing this.

> And what happens if you remove the QUIRK_NO_MSI flag for O2Micro
> controllers?  Maybe this is not needed anymore, or never really was needed.

Ayan writes:
| Correct, the QUIRK_NO_MSI is no longer needed.

Good.

| (a) Can you explain or point me to an explanation of how the Isochronous
| Cycle Timer register is used and the ramifications of not 'poking' it
| when the device is enabled?  What kind of functionality is lost?

Just a quick preliminary explanation (I'm in my lunch break):

We use the OHCI 1394 CycleTimer register to back the IEEE 1394 control and
status registers CYCLE_TIME and BUS_TIME.  Both registers allow clock
synchronization between interested nodes on the bus.

However, I am not aware of any application or protocol that actually uses
BUS_TIME.

On the other hand, CYCLE_TIME is used by
  - libffado (FireWire audio drivers in userspace)
  - libdc1394 (userspace library for capturing uncompressed video
    according to the IIDC alias DCAM standard)
in order to correlate time of packet reception with system time (in case
of libffado also packet transmission time since the audio drivers have to
maintain an outbound and inbound stream for each audio device).

Since these applications very much depend on CycleTimer, yet many
controllers implement it in one or another broken way, I came up with the
"test_cycle_time" utility at
http://user.in-berlin.de/~s5r6/linux1394/utils/.  Would be good if you
would check the O2 Micro controller with this.  Perhaps reduce the

    #define TEST_DURATION 60 /* seconds */

at the top of the source to something lower for a first try (2 seconds or
so), just in case that this is going to swamp your kernel log with
regAccessFail messages.  If that goes well, try with 60 seconds.

Asynchronous protocols like SBP-2 (storage etc., SCSI over 1394) or
IPv4-over-1394 do not use CYCLE_TIME or BUS_TIME.  Consumer video (DV and
MPEG2-TS per IEC 61883) related applications do not use them either as far
as I know.

| (b) Is there a way to do most of ohci_enable() only after a cable has
| been detected?

I believe there is almost nothing that could be deferred.

| (c) It seems like MSI was a red-herring.  Why do you think disabling it
| "fixed" earlier problems?

The difference in behavior if a device is already connected when the
driver is loaded --- vs. if a device is connected after the driver was
loaded --- was not known at the time.  I suspect the testing that lead to
the MSI disabling patch was tripped up by this difference.
-- 
Stefan Richter
-=====-===-- -=-= --===
http://arcgraph.de/sr/

