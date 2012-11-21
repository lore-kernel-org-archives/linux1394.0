From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 50851] Unable to connect Linux computer to Windows Vista over
	firewire - "old or out-of-date firmware"
In-Reply-To: <bug-50851-52301@https.bugzilla.kernel.org/>
References: <bug-50851-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Message-Id: <20121121135626.87FC411F886@bugzilla.kernel.org>
Date: Wed, 21 Nov 2012 13:56:26 +0000 (UTC)
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=50851


Stefan Richter <stefanr@s5r6.in-berlin.de> changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
             Status|NEW                         |RESOLVED
                 CC|                            |stefanr@s5r6.in-berlin.de
         Resolution|                            |INVALID




--- Comment #2 from Stefan Richter <stefanr@s5r6.in-berlin.de>  2012-11-21 13:56:26 ---
The conclusion of the github discussion is wrong.

If Windows complains about outdated SBP-2 target firmware, then this means
that either the SBP-2 unit directory in the Configuration ROM or whatever
expected SBP-2 transaction responses are not like Windows expects.

The contents of the unit directory and the SBP-2 transaction responses (if
needed) are both solely in the responsibility of the inception +
libforensic1394 userland software.

The kernel facilities that are required for these two aspects to work, i.e.
  - adding a custom unit directory (possibly together with additional
    descriptors) and exposing it to external nodes,
  - performing outbound asynchronous transactions to external nodes
    (for SBP-2 transaction status writes, if needed),
are known to work with userspace drivers and with kernelspace drivers.

So, you need to find out what the respective Windows versions want from an
SBP-2 target and need to implement that in inception.

Alternatively, you could set up a real SBP-2 target on the Linux node using the
"sbp-target" kernel driver which is available since kernel 3.5 and see if this
real SBP-2 target works better than the faked partial SBP-2 target which
inception implements.

If you need information about the SBP-2 protocol, there are links to the SBP-2
and SBP-3 specifications at
https://ieee1394.wiki.kernel.org/index.php/Specifications .

-- 
Configure bugmail: https://bugzilla.kernel.org/userprefs.cgi?tab=email
------- You are receiving this mail because: -------
You are watching the assignee of the bug.



