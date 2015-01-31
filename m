From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 90631] error status: 0:9 failed to reconnect
Date: Sat, 31 Jan 2015 17:47:14 +0000
Message-ID: <bug-90631-52301-MJSx6tKJup@https.bugzilla.kernel.org/>
In-Reply-To: <bug-90631-52301@https.bugzilla.kernel.org/>
References: <bug-90631-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=90631

Stefan Richter <stefanr@s5r6.in-berlin.de> changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
                 CC|                            |stefanr@s5r6.in-berlin.de

--- Comment #5 from Stefan Richter <stefanr@s5r6.in-berlin.de> ---
According to the GUID of your card reader, it is made by DataFab.

I have a different 1394b CF reader (hama Traveldrive CF IEEE 1394b) with which
I cannot reproduce the issue, unfortunately.

[The hama reader behaves in the following manner:  While no card is inserted,
all requests are responded to with RCODE_BUSY.  When a card is inserted, the
reader generates a bus reset, then begins to respond normally.  When the card
is pulled out, the reader generates a bus reset and returns to respond with
RCODE_BUSY again.  And so on.  This works reasonably well with the Linux driver
stack, provided that one waits long enough between removing one card and
inserting another different card:  The "busy" period needs to be long enough to
cause firewire-core to shut down the SBP-2 unit before the next card is
inserted.]

Regarding your comment 3 (attachment 162351):  Do I understand correctly that
the desirable behavior (detect an exchange of cards while the reader remains
plugged in) actually worked from 357 to 387, but failed from 453 to 461?  If my
understanding is correct, do you have a suggestion what was different between
the exchange at 357--387 and the one at 453--461?

-- 
You are receiving this mail because:
You are watching the assignee of the bug.



