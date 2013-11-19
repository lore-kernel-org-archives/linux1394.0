From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 64951] Canon MVX200 not found by dvgrab (was: Upgraded to 12.04
	and find the legacy firewire stack is no longer available)
Date: Tue, 19 Nov 2013 08:49:52 +0000
Message-ID: <bug-64951-52301-WKh1RIdKn6@https.bugzilla.kernel.org/>
In-Reply-To: <bug-64951-52301@https.bugzilla.kernel.org/>
References: <bug-64951-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=64951

Stefan Richter <stefanr@s5r6.in-berlin.de> changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
                 CC|                            |stefanr@s5r6.in-berlin.de
            Summary|Upgraded to 12.04 and find  |Canon MVX200 not found by
                   |the legacy firewire stack   |dvgrab (was: Upgraded to
                   |is no longer available      |12.04 and find the legacy
                   |                            |firewire stack is no longer
                   |                            |available)

--- Comment #2 from Stefan Richter <stefanr@s5r6.in-berlin.de> ---
Alan,

This may or may not be a kernel driver bug.  Bugzilla traffic regarding
Drivers-IEEE1394 is copied to linux1394-devel, with a moderation delay.

Nabeel,

the newer firewire stack has generally been working well for DV since before
the older ieee1394 stack was removed from the mainline kernel.  (Otherwise,
removing the older stack would not have been an option in the first place.) 
Let us find out why the newer stack does not yet work for you.

Which libraw1394 version do you have?  Libraw1394 2.0.8 contains a fix for
detection and control of various old camcorder models.  I suspect though that
your camcorder is of a newer kind than those addressed by that library update. 
Still, it would be good to update libraw1394 to 2.0.8 or later if there is
still an older one installed.  The current stable release of libraw1394 is
2.1.0.

While the camcorder is plugged in and switched on, what is the output of the
following two commands?
$ grep . /sys/bus/firewire/devices/*/*
$ ls -l /dev/fw*

-- 
You are receiving this mail because:
You are watching the assignee of the bug.



