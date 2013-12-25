From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 65151] firewire_ohci 0000:07:03.0: failed to read phy reg 2
	(with LSI FW323 controller)
Date: Wed, 25 Dec 2013 15:35:31 +0000
Message-ID: <bug-65151-52301-EciMitgdyC@https.bugzilla.kernel.org/>
In-Reply-To: <bug-65151-52301@https.bugzilla.kernel.org/>
References: <bug-65151-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=65151

Stefan Richter <stefanr@s5r6.in-berlin.de> changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
                 CC|                            |stefanr@s5r6.in-berlin.de
            Summary|firewire_ohci 0000:07:03.0: |firewire_ohci 0000:07:03.0:
                   |failed to read phy reg 2    |failed to read phy reg 2
                   |                            |(with LSI FW323 controller)

--- Comment #3 from Stefan Richter <stefanr@s5r6.in-berlin.de> ---
Does this happen always (on boot), or sometimes, or rarely?

I remember to have this seen at a single occasion on a Macmini1,1 with FW323. 
I do not boot this mini very often.

This issue could be a regression since
https://git.kernel.org/linus/bd972688eb24.  The kernel command line parameter
firewire_ohci.quirks=0x1000 would switch off the quirk which bd972688eb24
introduced.  (Syntax not checked.  If you test this, make sure that the
parameter came through:  "cat /sys/module/firewire_ohci/parameters/debug"
should show 4096 then.)

-- 
You are receiving this mail because:
You are watching the assignee of the bug.



