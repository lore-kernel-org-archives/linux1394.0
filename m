From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 76921] raw1394_arm_register() fails on kernel 3.14.x
Date: Fri, 30 May 2014 07:10:14 +0000
Message-ID: <bug-76921-52301-I0kQaBvwMT@https.bugzilla.kernel.org/>
In-Reply-To: <bug-76921-52301@https.bugzilla.kernel.org/>
References: <bug-76921-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=76921

--- Comment #4 from Fabien Spindler <Fabien.Spindler@inria.fr> ---
With the vendor we were able to do the changes to make the device working with
addresses in the private space (0xffff'e000'0000...0xffff'efff'ffff inclusive).

I agree with you that it seems better for compat to extend the DMA optionally.

For me the ticket can be closed.

Thanks

-- 
You are receiving this mail because:
You are watching the assignee of the bug.



