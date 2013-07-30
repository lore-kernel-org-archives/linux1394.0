From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 60171] firewire camera - DMA ring buffer being read/played
	twice in YUV422 mode
Date: Tue, 30 Jul 2013 14:07:58 +0000
Message-ID: <bug-60171-52301-p9wZSPs2p7@https.bugzilla.kernel.org/>
In-Reply-To: <bug-60171-52301@https.bugzilla.kernel.org/>
References: <bug-60171-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=60171

Stefan Richter <stefanr@s5r6.in-berlin.de> changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
             Status|NEW                         |RESOLVED
         Resolution|---                         |CODE_FIX

--- Comment #6 from Stefan Richter <stefanr@s5r6.in-berlin.de> ---
fixed in mainline for v3.11(-rc4...) by
https://git.kernel.org/linus/0699a73af381

-- 
You are receiving this mail because:
You are watching the assignee of the bug.



