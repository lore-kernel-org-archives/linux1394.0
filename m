Date: Fri, 20 Apr 2012 21:47:19 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
Message-ID: <20120420214719.689800da@stein>
In-Reply-To: <4F8E8B7E.7010900@free-h.org>
References: <4F7ACD74.8000206@free-h.org> <20120406094945.3458772d@stein>
	<CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>
	<4F847673.6050709@free-h.org> <20120410220811.083f5e34@stein>
	<20120410222509.441742aa@stein> <4F8D8AFC.2060904@free-h.org>
	<20120417221519.3c80385d@stein> <4F8DD20E.1060005@canonical.com>
	<20120417235524.2ab17063@stein> <4F8E8B7E.7010900@free-h.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Anael <anael@free-h.org>
Cc: Ayan George <ayan.george@canonical.com>, linux1394-devel@lists.sf.net, Ming Lei <ming.lei@canonical.com>

On Apr 18 Anael wrote:
> First of all, I want to many thanks Ayan, who provide me a properly 
> compiled kernel :-)
> 
> I was able to boot the 3.2 kernel, but I can't connect nor eth0 nor wlan0.
> The kernel log before trying to suspend is :
> > Apr 18 11:06:04 Anael-Ubuntu-IUT kernel: [    4.093346] firewire_ohci 
> > 0000:09:00.0: PCI INT A -> GSI 17 (level, low) -> IRQ 17
> > Apr 18 11:06:04 Anael-Ubuntu-IUT kernel: [    4.093360] firewire_ohci 
> > 0000:09:00.0: setting latency timer to 64
> > Apr 18 11:06:04 Anael-Ubuntu-IUT kernel: [    5.264831] firewire_ohci 
> > 0000:09:00.0: SClk is off, cannot write register 0x0f0
> > Apr 18 11:06:04 Anael-Ubuntu-IUT kernel: [    5.264883] firewire_ohci 
> > 0000:09:00.0: PCI INT A disabled
> > Apr 18 11:06:04 Anael-Ubuntu-IUT kernel: [    5.264893] firewire_ohci: 
> > probe of 0000:09:00.0 failed with error -11  

At least a positive aspect of this is that the failure is consistent with
what Ayan reported now too.  So the failures are not very random.

> When I try to suspend the computer, the tty7 is coming black, but 
> nothing appears : the computer was still power-up.
> I was unable to switch to tty[1-6].
> 
> So I hard reboot the computer, and try to boot on the 3.0 (mandatory) 
> kernel.
> Again, my networks devices wasn't up.

Hard to say whether this was a direct consequence of the FireWire
controller failures, or something else with the new kernel.

Could be that my firewire-ohci patch does not clean up sufficiently when
it fails halfway during controller initialization.  I need to have a look
at that.

> I reboot the computer, check the system state with the Dell Utilities 
> "integrated" (hidden partition), and boot on a 2.6 kernel.
> So at this time it's ok, all network devices appears to be connected.

Well, I am relieved that you got it back into a working state.

Thank you very much for going through the trouble to test all this.
-- 
Stefan Richter
-=====-===-- -=-- =-=--
http://arcgraph.de/sr/

