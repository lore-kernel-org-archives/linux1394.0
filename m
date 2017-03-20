From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 194913] Unstable issues with FW643 and firewire_ohci
Date: Mon, 20 Mar 2017 08:44:16 +0000
Message-ID: <bug-194913-52301-hM5gtMADE2@https.bugzilla.kernel.org/>
In-Reply-To: <bug-194913-52301@https.bugzilla.kernel.org/>
References: <bug-194913-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=3D194913

Julian (dev@psyrium.com.au) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
             Status|NEW                         |RESOLVED
         Resolution|---                         |UNREPRODUCIBLE

--- Comment #3 from Julian (dev@psyrium.com.au) ---
I'm going to close this as resolved. with quirks=3D0x10 or quirks=3D0. Sett=
ing pci
latency in bios I am unable to replicate this error with the kernels I'm
currently using. For now i'm considering an external hardware fault (device=
 or
controller).
Can't for the life of me replicate it.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.


