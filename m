Date: Mon, 14 May 2012 08:44:21 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [Bug 43247] O2 micro SD/MMC+1394 controller: 1394 device can't work
	(Register access failure)
Message-ID: <20120514084421.6bec2ecc@stein>
In-Reply-To: <bug-43247-4803@https.bugzilla.kernel.org/>
References: <bug-43247-4803@https.bugzilla.kernel.org/>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Ayan George <ayan.george@canonical.com>, jennifer.li@o2micro.com, Anael <anael@free-h.org>

On May 14 bugzilla-daemon@bugzilla.kernel.org wrote:
> https://bugzilla.kernel.org/show_bug.cgi?id=43247
> 
>            Summary: 1394 device can't work
>            Product: Drivers
>            Version: 2.5
>     Kernel Version: 2.6.38 and later
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: high
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: jennifer.li@o2micro.com
>         Regression: No
> 
> 
> Hi,
> 
> The 1394 initial process will fail and show " Apr  2 11:42:20 localhost kernel:
> firewire_ohci: Register access failure - please notify
> linux1394-devel@lists.sf.net".
> 
> This issue has happened in the O2 micro SD/MMC+1394 combo function chip + DELL
> platform Vans or Latitude E5520. We can find the same issue in J-micro USB+1394
> combo pci expresses card + DELL platform Vans or Latitude E5520.
> 
> We found the problem was caused by the initialization process. If the two
> devices have initial in the same time, the 1394 device can't work. If we have
> plug in the 1394 device and boot into OS, the 1394 device can work well.
> 
> Best regards,
> Jennifer
> 

Current discussion:
http://marc.info/?t=133346965500001

Potential solutions, not yet fully confirmed:

(a) After the CycleTimer acces in ohci_enable(), clear regAccessFail and
proceed with controller initialization.
Patch series:
http://git.kernel.org/?p=linux/kernel/git/ieee1394/linux1394.git;a=shortlog;h=refs/heads/o2micro
Configure a file in /etc/modprobe.d/ with the line:
options firewire-ohci cycle_timer_hard_fail=0 sclk_retries=0

Or

(b) Defer ohci->bus_time initialization and updates until the bus time CSR
is accessed for the first time.
Patch:
http://marc.info/?l=linux1394-devel&m=133611307930958

----------------

At this point, we especially need someone to test this latter patch and to
check
  - whether this gets the sequence "boot with firewire-ohci automatically
    loaded -> plug in 1394 device -> access device" to work,
  - whether this makes suspend/ resume work repeatedly (Linux does not hang
    during suspend or resume without 1394 device connected; 1394 device can
    be plugged in and accessed after resume; 1394 device can be plugged in
    before suspend and still be accessed after resume).
-- 
Stefan Richter
-=====-===-- -=-= -===-
http://arcgraph.de/sr/



