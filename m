From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 65151] firewire_ohci 0000:07:03.0: failed to read phy reg 2
	(with LSI FW323 controller)
Date: Thu, 27 Feb 2014 08:31:56 +0000
Message-ID: <bug-65151-52301-9aZOG5CcEg@https.bugzilla.kernel.org/>
In-Reply-To: <bug-65151-52301@https.bugzilla.kernel.org/>
References: <bug-65151-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=65151

Stefan Richter <stefanr@s5r6.in-berlin.de> changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
     Kernel Version|3.12.6                      |3.10 and later
         Regression|No                          |Yes

--- Comment #8 from Stefan Richter <stefanr@s5r6.in-berlin.de> ---
Peter Hurley confirms that this is a regression since 3.10
(https://git.kernel.org/linus/bd972688eb24).  On some combinations of hardware
and kernel, the probability of occurrence of this initialization failure can be
up to the order of 50%.

On my spare PC which I mentioned in comment 3, I now ran a number of repeated
warm boots and some cold boots with 3.13.5 and got no failure with circa 10
boots with CONFIG_HZ=100 and three failures with circa 15 boots with
CONFIG_HZ=1000.  Again I was able to work around the failure by unloading and
reloading firewire-ohci.

-- 
You are receiving this mail because:
You are watching the assignee of the bug.



