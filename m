From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 43247] O2 micro SD/MMC+1394 controller: 1394 device can't work
	(Register access failure)
In-Reply-To: <bug-43247-52301@https.bugzilla.kernel.org/>
References: <bug-43247-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Message-Id: <20120718094106.5101F11F83C@bugzilla.kernel.org>
Date: Wed, 18 Jul 2012 09:41:06 +0000 (UTC)
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=43247





--- Comment #24 from jennifer <jennifer.li@o2micro.com>  2012-07-18 09:41:06 ---
(In reply to comment #23)
> OK, I see.  When both drivers are loaded near the same time via udev,
> the firewire driver doesn't work correctly.  I don't know of anything
> that serializes driver registration from dynamically loaded modules.
> 
> I wouldn't bother with the resume issue until after the load-time
> issue is resolved because suspend/resume makes things harder to debug.
>  You might be able to try loading/unloading the modules in a loop to
> reproduce the issue in a single boot.
> 

We have tried to load/inload the firewire driver but it is unworkable.
This is the test process: boot into Linux -> rmmod firewire -> insmod firewire
-> firewire device still unworkable

-- 
Configure bugmail: https://bugzilla.kernel.org/userprefs.cgi?tab=email
------- You are receiving this mail because: -------
You are on the CC list for the bug.
You are watching the assignee of the bug.



