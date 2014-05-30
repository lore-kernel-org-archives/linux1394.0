From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 76921] raw1394_arm_register() fails on kernel 3.14.x
Date: Fri, 30 May 2014 19:59:55 +0000
Message-ID: <bug-76921-52301-Jh99uFHf2B@https.bugzilla.kernel.org/>
In-Reply-To: <bug-76921-52301@https.bugzilla.kernel.org/>
References: <bug-76921-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=76921

Stefan Richter <stefanr@s5r6.in-berlin.de> changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
             Status|ASSIGNED                    |RESOLVED
         Resolution|---                         |CODE_FIX

--- Comment #5 from Stefan Richter <stefanr@s5r6.in-berlin.de> ---
Thanks for looking into a solution from your end together with the vendor.
Meanwhile, a fix is pending for release in 3.15 (-rc8 or -final) and for
backmerge into the 3.14.x stable series:
http://git.kernel.org/linus/2fe2023adf69

-- 
You are receiving this mail because:
You are watching the assignee of the bug.



