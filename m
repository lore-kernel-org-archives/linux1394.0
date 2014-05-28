From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 76921] raw1394_arm_register() fails on kernel 3.14.x
Date: Wed, 28 May 2014 12:45:34 +0000
Message-ID: <bug-76921-52301-2niHBICxSA@https.bugzilla.kernel.org/>
In-Reply-To: <bug-76921-52301@https.bugzilla.kernel.org/>
References: <bug-76921-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=76921

--- Comment #2 from Fabien Spindler <Fabien.Spindler@inria.fr> ---
Stefan thanks for you feedback.

I tried to modify test_arm_register.c by using the private space and it works
well on both 3.13 and 3.14 kernels.

But since I don't have the source code of my device (it is a robot) I'm not
able to change the address for the moment. I have contacted the vendor to see
if they can change that.

Fabien

-- 
You are receiving this mail because:
You are watching the assignee of the bug.



