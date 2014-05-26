From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 76921] raw1394_arm_register() fails on kernel 3.14.x
Date: Mon, 26 May 2014 13:59:28 +0000
Message-ID: <bug-76921-52301-NhxgaLE816@https.bugzilla.kernel.org/>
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
                 CC|                            |stefanr@s5r6.in-berlin.de

--- Comment #1 from Stefan Richter <stefanr@s5r6.in-berlin.de> ---
Thanks for the report.

Since kernel v3.14, the lowermost 128 TB of the 48bit address space (i.e.
0x0000'0000'0000...0x7fff'ffff'ffff inclusive) are set aside for physical DMA. 
http://git.kernel.org/linus/fcd46b34425d

On a related note, IEEE 1212 specifies the lowermost 256 TB minus 512 MB (i.e
the range at 0x0000'0000'0000...0xffff'dfff'ffff inclusive) as "memory space"
("read and write transactions do not have side effects"), the next 256 MB (i.e.
0xffff'e000'0000...0xffff'efff'ffff inclusive) as "private space", "allocated
for vendor-dependent uses *local* to the node" (emphasis mine), and the
remaining 256 MB (i.e. 0xffff'f000'0000...0xffff'ffff'ffff inclusive) as
"register space".  Within the latter, the first 2048 bytes are reserved for
IEEE 1212/ IEEE 1394 general registers, meaning that the range above this
(called "units space", 0xffff'f000'0800...0xffff'ffff'ffff inclusive) is
available for unit architecture defined registers.

Do you require to put your registers already close above the 4 GB barrier, e.g.
because you need to interoperate with an unmodifiable system at this range?  If
so, then we need to make the new v3.14 behavior optional instead of mandatory
default.  Or can you work with respectively higher addresses easily?

-- 
You are receiving this mail because:
You are watching the assignee of the bug.



