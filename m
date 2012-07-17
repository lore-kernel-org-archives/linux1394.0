From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 43247] O2 micro SD/MMC+1394 controller: 1394 device can't work
	(Register access failure)
In-Reply-To: <bug-43247-52301@https.bugzilla.kernel.org/>
References: <bug-43247-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Message-Id: <20120717182501.7996511F9BE@bugzilla.kernel.org>
Date: Tue, 17 Jul 2012 18:25:01 +0000 (UTC)
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=43247





--- Comment #21 from Bjorn Helgaas <bhelgaas@google.com>  2012-07-17 18:25:01 ---
> 1.)  Is there a kernel parameter which Jennifer could try in order to force serialized PCI driver probing?

I don't understand the question here.  As far as I know, drivers
compiled statically into the kernel are already initialized serially,
via the do_initcalls() -> do_initcall_level(6) path.  The PCI core
enumerates all the devices, then when we call each driver's
module_init() function (serially), the module_init() function will
register the driver, and the driver core will call the driver's
.probe() function for every matching PCI device.

> 2.)  If there is one and if this turns out to cure the issue in testing:
> How can I implement serialization between the O2Micro FireWire .probe() and .resume() on one hand and the O2Micro SDHCI .probe() and .resume() on the other hand?

If serialization is required between two drivers, that sounds like a
driver bug.  What are the two drivers involved?

-- 
Configure bugmail: https://bugzilla.kernel.org/userprefs.cgi?tab=email
------- You are receiving this mail because: -------
You are on the CC list for the bug.
You are watching the assignee of the bug.



