From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 64951] New: Upgraded to 12.04 and find the legacy firewire
	stack is no longer available
Date: Thu, 14 Nov 2013 13:46:07 +0000
Message-ID: <bug-64951-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=64951

            Bug ID: 64951
           Summary: Upgraded to 12.04 and find the legacy firewire stack
                    is no longer available
           Product: Drivers
           Version: 2.5
    Kernel Version: 3.4
          Hardware: All
                OS: Linux
              Tree: Mainline
            Status: NEW
          Severity: normal
          Priority: P1
         Component: IEEE1394
          Assignee: drivers_ieee1394@kernel-bugs.osdl.org
          Reporter: hafiz_nabeel91@hotmail.com
        Regression: No

I used this stack for DV capture via a Firewire PCI card. Prior to 11.10, I
disabled juju (it wouldn't see the camera or DV deck) and the legacy stack
worked fine.

I'm unable to locate the legacy stack and, thus, am stuck without DV capture
firewire support. So my preference is either to:

1) Get the new juju firewire stack to function properly for DV
capture/digitalizing.

or

2) Obtain and use the legacy firewire stack.

Am aware this is an on going issue. Still, any ideas?

Ubuntu sees the firewire PCI card but not the connected DV deck/camera:

02:07.0 FireWire (IEEE 1394): Agere Systems FW322/323 (rev 61)

Also have tried a PCI 1394 card with a different chipset:

02:07.0 FireWire (IEEE 1394): VIA Technologies, Inc. VT6306/7/8 [Fire II(M)]
IEEE 1394 OHCI Controller (rev 46)

miniDV camera using: Canon MVX200.

DVgrab reports no camera available:

$ dvgrab -i
Error: no camera exists

Have reviewed and tried the Ubuntu user documents (now outdated) to enable 1394
to capture video from a DV camera without success.

I suppose I could use a live CD for an older version of Ubuntu for capture or
dual boot. Those options seem rather silly as, surely, firewire DV camera
capture should be supported in the latest kernel.

This would seem even more important (at least to those of us who cut video and
wish to do so on a Linux box) as the free, Open Source Lightworks for Linux is
only months away from release.

-- 
You are receiving this mail because:
You are watching the assignee of the bug.



