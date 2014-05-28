From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 65151] firewire_ohci 0000:07:03.0: failed to read phy reg 2
	(with LSI FW323 controller)
Date: Wed, 28 May 2014 12:33:53 +0000
Message-ID: <bug-65151-52301-8xDuTq5rxm@https.bugzilla.kernel.org/>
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
             Status|ASSIGNED                    |RESOLVED
         Resolution|---                         |CODE_FIX

--- Comment #10 from Stefan Richter <stefanr@s5r6.in-berlin.de> ---
Fixed in v3.14 (https://git.kernel.org/linus/0ca49345b6f4).

Fix was also merged into v3.13.7, v3.12.15, v3.11.10.7.
Fix is queued for v3.10.x, will probably be released in v3.10.41.

For the record, the related but separate issue with FW643 rev8 is unresolved at
this time.  That issue is not a regression, and that issue was in fact not
fixed by bd972688eb24 which regressed for FW323.  Current notes on the FW643
rev8 issue:  http://marc.info/?l=linux1394-devel&m=140062486505938 ("Re: FW643"
on 2014-05-20).

-- 
You are receiving this mail because:
You are watching the assignee of the bug.



