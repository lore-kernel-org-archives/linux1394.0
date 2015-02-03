From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 90631] FireWire Compact Flash card reader unable to handle card
	change (error status: 0:9 failed to reconnect; or sbp2_scsi_abort)
Date: Tue, 03 Feb 2015 21:58:20 +0000
Message-ID: <bug-90631-52301-eaXDzJhfaO@https.bugzilla.kernel.org/>
In-Reply-To: <bug-90631-52301@https.bugzilla.kernel.org/>
References: <bug-90631-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=90631

--- Comment #7 from Stefan Richter <stefanr@s5r6.in-berlin.de> ---
Please attach /sys/bus/firewire/devices/fw1/config_rom.  (This is a binary
file.  If you prefer you can convert it into an annotated hexdump with a python
script called "crpp" from http://me.in-berlin.de/~s5r6/linux1394/utils/, but I
can do that conversion too.)

Also, when your time permits, please create another kernel log after enabling
self-ID packet logging:
$ sudo dd of=/sys/module/firewire_ohci/parameters/debug <<< 2
This is supposed to add lines similar to the following ones to the kernel log
whenever the FireWire bus is reset:
firewire_ohci 0000:12:03.0: 2 selfIDs, generation 12, local node ID ffc1
firewire_ohci 0000:12:03.0: selfID 0: 807f8f80, phy 0 [p..] S400 gc=63 -3..-10W
Lc
firewire_ohci 0000:12:03.0: selfID 0: 817f8cd2, phy 1 [c-.] S400 gc=63 -3W Lci

Best would be such a debug log with incidences not only of unsuccessful card
replugs, but also with one or another of the rare successful replugs.

-- 
You are receiving this mail because:
You are watching the assignee of the bug.



