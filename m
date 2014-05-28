From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 76921] raw1394_arm_register() fails on kernel 3.14.x
Date: Wed, 28 May 2014 14:48:58 +0000
Message-ID: <bug-76921-52301-sqBybGJeht@https.bugzilla.kernel.org/>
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
             Status|NEW                         |ASSIGNED

--- Comment #3 from Stefan Richter <stefanr@s5r6.in-berlin.de> ---
When we added the 128 TB physical DMA support by commit fcd46b34425d, we were
already aware of one vendor using IEEE 1212 Memory Space for registers:  Echo
Fireworks protocol for some audio devices, with registers at
[0xecc0'0000'0000...0xecc0'0000'0200) at the device and
[0xecc0'8000'0000...0xecc0'8000'0200) at the controlling PC.  Therefore we kept
a little bit of a distance from these addresses which are still well within the
OHCI-1394 maximum allowed physical range.

Learning that the [0x0010'0000'0000...0x0010'0001'0000) range which you are
using was defined by a device vendor, rather than being random Joe Programmer's
ad-hoc choice of address, convinces me that we need to revert to the 3.13 and
earlier status:
  - Request reception above 0x0001'0000'0000 supported,
  - physical DMA above 0x0001'0000'0000 unsupported.
Going forward, we can implement _optional_ support for physical DMA above
0x0001'0000'0000 (again preventing request reception at those addresses),
subject to the local administrator's active choice.  Obviously, this will make
the physical DMA feature less powerful, because it will be unavailable despite
kernel support if the target system isn't explicitly configured for it. 
However, request reception at those lower ranges was a working feature before,
there the new physical DMA feature needs to take a back seat.

Maybe your device vendor will agree to change the addresses for you, but others
may not be as lucky.

-- 
You are receiving this mail because:
You are watching the assignee of the bug.



