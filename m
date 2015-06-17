From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 10935] fw-ohci: ALi M52xx unsupported
Date: Wed, 17 Jun 2015 20:19:33 +0000
Message-ID: <bug-10935-52301-yR7Zgdju8n@https.bugzilla.kernel.org/>
In-Reply-To: <bug-10935-52301@https.bugzilla.kernel.org/>
References: <bug-10935-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=10935

--- Comment #17 from Andreas Mohr <andi@lisas.de> ---
So I decided to revisit this recently, and it turned out that things are a lot
brighter than they used to be: while this card caused an awful amount of issues
(PC lockup when loading USB EHCI driver, lockup when loading firewire-ohci,
instant reboot on suspend or shutdown, ...), I now strongly suspect that at
least the instant-reboot issue is a "exceedingly boringly normal" thing
(plus..... further candy items below :):

http://www.tonymacx86.com/general-help/65531-gigabyte-uefi-bios-startech-firewire-pcie-card-sleep-wake-shutdown-restart-issues-thread-8.html
documents (in very detailed form, yet with no final solution there) a very
large number of issues with various Firewire cards and instant-re-wakeup of PC
hardware.

HOWEVER, once I found that I could disable AWARD BIOS v6.00PG "Power Management
Settings" -> "IRQ/Event Activity Detect" -> "PCI PowerOn wakeup", there was
*NO* instant automatic re-wakeup occurring any more, which meant that I could
finally keep this card installed permanently, for much more productive
analysis.

For this particular issue, I now strongly suspect that re-enabling PCI PowerOn
wakeup in BIOS and then manually fiddling with relevant bits in PCI CAP_PM
range (this seems best described in ohci1206.pdf, interestingly - see PME_EN
bit probably!) at one or more PCI sub devices of my combo card ought to be able
to successfully keep my box from doing wakeup despite PCI PME wakeup in general
(i.e., for all other cards!) being activated in BIOS (I really ought to have
this verified ASAP). Then it's possibly only a matter of adding a PCI quirk for
certain devices on this card, but perhaps for certain environment conditions
only (e.g.: weird BIOS with ACPI PCI PME wakeup config issues?).
Quite possibly dito for many other PCI cards with PME wakeup issues.

keywords: PCI PME wakeup instant suspend resume poweron powerup.


Also, after many hours of debugging, I accidentally (IIRC) figured out that
skipping BIBimageValid.Set (i.e., ignoring config ROM stuff) will suddenly make
the FireWire part of this ALi M5271 card work i.e. have AT events (more or
less... operating HDD via SBP2, etc.) properly without getting stuck in
busReset screaming IRQ storm lockups (keywords, anyone?).
Since there were several reports that it worked with old ieee1394 driver, I
just did an investigation and found that ieee1394 as of 2.6.36 did not even
contain a define for BIBimageValid at all!!! (one, two, three: "blech!!").


This very moment I'm in the process of submitting a simple and precise
quirk-based hotfix patch for this card. If anyone could revisit inoperative
cards (prime candidate: nForce2) with this BIBimageValid disabled one-trick
pony, then that would be useful one would think.

Big thanks also go to the very informative discussion over at
"[firewire] plugging device into nForce2 controller hangs system"
https://bugzilla.redhat.com/show_bug.cgi?id=244576

-- 
You are receiving this mail because:
You are watching the assignee of the bug.



