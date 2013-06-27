From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 60171] firewire camera - DMA ring buffer being read/played
	twice in YUV422 mode
In-Reply-To: <bug-60171-52301@https.bugzilla.kernel.org/>
References: <bug-60171-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Message-Id: <20130627002614.5ECBD11FA5F@bugzilla.kernel.org>
Date: Thu, 27 Jun 2013 00:26:14 +0000 (UTC)
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=60171





--- Comment #3 from Stepan Salenikovich <stepan.salenikovich@gmail.com>  2013-06-27 00:26:14 ---
Ok, so the regression seems to happen going from 3.3.8 to 3.4.1

-- 
Configure bugmail: https://bugzilla.kernel.org/userprefs.cgi?tab=email
------- You are receiving this mail because: -------
You are watching the assignee of the bug.



