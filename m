Subject: Multiple LUNs Issue
From: Mark Knecht <markknecht@attbi.com>
Message-Id: <1050706071.3812.5.camel@Wizard>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 18 15:47:11 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux-1394-Users <linux1394-user@lists.sourceforge.net>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

Hi,
   I'm sorry for not remembering who was dealing with this problem
recently, and if you already know this, or have solved it, then I
apologize for wasting bandwidth, but as I remember the problem someone
was having, you had multiple devices in a 1394 drive box, but the kernel
was seeing only the first one.

   I'm building a kernel right now for Alsa sound stuff and noticed that
the default option under SCSI Support 'Probe all LUNs on SCSI device'
was set to no. It's not an issue for me, but made me remember this
issue. 

   I'm just guessing that possibly your kernel is set up to only look at
the first LUN?

   Again, if I'm wasting bandwidth, I apologize. I have no time right
now to go dig out the complete thread from the archives.

Cheers
-- 
Mark Knecht <markknecht@attbi.com>




