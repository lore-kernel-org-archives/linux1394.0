From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 194913] Unstable issues with FW643 and firewire_ohci
Date: Sun, 19 Mar 2017 20:25:15 +0000
Message-ID: <bug-194913-52301-XqIcvhewcW@https.bugzilla.kernel.org/>
In-Reply-To: <bug-194913-52301@https.bugzilla.kernel.org/>
References: <bug-194913-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=3D194913

--- Comment #2 from Julian (dev@psyrium.com.au) ---
This error hasn't shown up since I set quirks=3D0 (default) and the PCI lat=
ency
Timer from 128 to 32.
The I've had with this driver existed on vanilla 4.9.10.

I'll attempt to duplicate a consistent error and will use the vanilla kernel
(4.9.13).

--=20
You are receiving this mail because:
You are watching the assignee of the bug.


