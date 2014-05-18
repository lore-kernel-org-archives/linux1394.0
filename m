Date: Mon, 19 May 2014 01:10:29 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: FW643 (was: drivers/firewire/ patch backlog)
Message-ID: <20140519011029.1d61cb4b@kant>
In-Reply-To: <20140331172631.68a66781@stein>
References: <20140331172631.68a66781@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Mar 31 Stefan Richter wrote:
> One thing which I would like to solve still in the 3.15-rc timeframe is
> the FW643-e2 initialization issue.  My FW643-e and FW643-e2 cards have in
> common that I have not observed the issue on them so far, and that they
> have just two physical beta ports per chip.  Soon I will probably get
> another FW643(-e2 maybe) card with 2 beta and 1 alpha port.  Maybe that
> card will behave differently, or maybe not.

Not sure, but it appears as if it does.  I arranged for a spare PC, put the
new FW643-e2 card into it, and rebooted this PC many times today (i.e.
warmbooted it). Among the many boots, there were several occurrences of
"failed to read phy reg 1" + "... reg 5" during modprobe while booting,
and a some of "... reg 4".  (1 + 5 is due to fw_send_phy_config +
reset_bus, and 4 is due to ohci_enable.)

On the other hand, there were no such incidents in a long series of
echo $xy > /sys/bus/pci/drivers/firewire_ohci/unbind and .../bind tests.

All tests were done with all three ports of the card unconnected, on
kernel 3.14 AMD64 SMP PREEMPT HZ=100.

There were 66 successful boots versus 16 failed boots (4x of the reg 4
kind, 12x of the reg 1+5 kind).

In some of the failure cases I checked what is minimally required to get
the controller into working condition:
The "failed to read phy reg 4" case was recoverable simply by
    echo $xy >/sys/bus/pci/drivers/firewire_ohci/bind.
The reg 1 + reg 5 cases were recoverable by
    echo $xy >/sys/bus/pci/drivers/firewire_ohci/unbind
        (which caused another collateral "failed to read phy reg 4")
    echo $xy >/sys/bus/pci/drivers/firewire_ohci/bind
        (which brought up the link and phy fully operational).
modprobe would of course work the same, except for affecting other 1394
controllers, if any are present in the system.

To do:
Patch the former timing fix back into firewire-ohci (but now in a FW643-e2
specific manner --- or FW643-e/e2 or FW643 specific?) and repeat the
reboot tests.
-- 
Stefan Richter
-=====-====- -=-= =--=-
http://arcgraph.de/sr/



