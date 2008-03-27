Message-ID: <47EC0F6D.5050806@s5r6.in-berlin.de>
Date: Thu, 27 Mar 2008 22:19:41 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 10342] New: Add SBP2_WORKAROUND_128K_MAX_TRANS workaround
	for Prolific PL3507 bridge
References: <bug-10342-4803@http.bugzilla.kernel.org/>
	<47EC0E98.4010207@s5r6.in-berlin.de>
In-Reply-To: <47EC0E98.4010207@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bugme-daemon@bugzilla.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

Please try 2.6.25-rc7 (or 2.6.25 when it comes out, or 2.6.24 + firewire 
patches from http://me.in-berlin.de/~s5r6/linux1394/updates/ --- 
whatever suits you most) without the 128k workaround.

Among the other misc fixes and improvements, the patch "firewire: 
fw-sbp2: set single-phase retry_limit" should considerably stabilize 
PL3507 based devices.
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commit;h=51f9dbef5be41f3ff6000c874741a3a357f9bad7

I suspect the PL3507 does not need the 128 request size limit.
-- 
Stefan Richter
-=====-==--- --== ==-==
http://arcgraph.de/sr/



