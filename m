Message-ID: <3E5EA4BB.7020507@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: What happened to raw1394_iso_xmit_init?!?!
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 15:53:09 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

I recently updated to the latest 1394 stuff (803 of the ieee 2.4 branch; 
103 of libraw). All of multisend, howdysend, satsend are now failing 
this function:

raw1394_iso_xmit_init: Inappropriate ioctl for device

I think I was using rev 98 of libraw before (don't remember which ieee 
version, it was before the trunk became 2.5 specific). I'm using kernel 
2.4.19, and have recently switched to gcc3.2 (instead of 3.0).

Any ideas what gives?

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




