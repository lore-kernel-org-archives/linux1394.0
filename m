From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 90631] error status: 0:9 failed to reconnect
Date: Fri, 02 Jan 2015 19:28:45 +0000
Message-ID: <bug-90631-52301-fFGiZdLaZe@https.bugzilla.kernel.org/>
In-Reply-To: <bug-90631-52301@https.bugzilla.kernel.org/>
References: <bug-90631-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=90631

--- Comment #3 from Chris Murphy <bugzilla@colorremedies.com> ---
Created attachment 162351
  --> https://bugzilla.kernel.org/attachment.cgi?id=162351&action=edit
journal-3.18.1.txt

Reboot with 3.18.1, used journalctl -o short-monotonic -f (attached) while
making notes of what I'm doing related to monotonic time. The line numbers
below are monotonic time, and apply only to this attached journal.


295 plug-in CF card reader with CF card already in it
335 eject CF card icon in Nautilus
357 physically remove CF card from reader, the reader is still plugged into the
FW port
387 insert CF card (Nautilus finds and mounts it)
445 eject CF card in Nautilus
453 physically remove CF card from reader, again reader itself remains
connected
461 insert CF card (this time it does not appear in Nautilus) no further user
action taken from this point on, I literally walked away from the computer for
10+ minutes.

-- 
You are receiving this mail because:
You are watching the assignee of the bug.



