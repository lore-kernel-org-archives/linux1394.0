Message-ID: <4028C0E5.5090803@espycorp.com>
From: Rich Natale <rich@espycorp.com>
MIME-Version: 1.0
Subject: raw1394 iso transmits
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 10 03:32:00 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I am working on a project where I am receiving iso packets from a tuner 
and everything is working fine in that configuration. However, another 
piece of this project is to simulate the tuner which requires me to 
transmit iso packets. When I attempt this, my system hangs immediately 
and only responds to a power cycle. I then attempted to use sendiso, but 
I get the same result. I tried sendiso on another computer and again, it 
hung. Both of these computers are running Redhat 9.0. libraw1394 is at 
0.9.0-8. Is there a known issue with iso xmits in this driver? Any ideas 
would be greatly appreciated.

Thanks,
Rich




