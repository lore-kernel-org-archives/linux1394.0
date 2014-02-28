From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 43247] O2 micro SD/MMC+1394 controller: 1394 device can't work
	(Register access failure)
Date: Fri, 28 Feb 2014 10:36:56 +0000
Message-ID: <bug-43247-52301-1NIQ07Z42Q@https.bugzilla.kernel.org/>
In-Reply-To: <bug-43247-52301@https.bugzilla.kernel.org/>
References: <bug-43247-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=43247

--- Comment #32 from Stefan Richter <stefanr@s5r6.in-berlin.de> ---
If concurrent initialization is the problem, could a simple

        if (dev->vendor == 0x1217 &&
            (dev->device == 0x11f7 || dev->device == 0x13f7))
                ssleep(7); /* 7 is lucky */

right at the top of firewire-ohci's pci_probe() and pci_resume() do the trick? 
Or is it already too late at the time when PCI core calls the driver methods?

Is probing and PM resume parallelized in _all_ kernel configurations, or would
this hack to be dependent on some CONFIG_XYZ variable to avoid a global stall
by this hack?

-- 
You are receiving this mail because:
You are on the CC list for the bug.
You are watching the assignee of the bug.



