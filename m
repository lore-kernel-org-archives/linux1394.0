Message-ID: <3E1C9CC8.1030401@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: multiget/satget not working with latest revs?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  8 13:50:01 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

Dan,

I satget/multiget don't seem to be working with the latest revs (ieee 
740, libraw 100). I built with the latest multi-enable patch you had 
given. Both satsend/multisend seem to work ok, but multiget/satget just 
sit there. Just blocks on loop_iterate(). I'm doing the two cards 
loopback thing.

Also, satsend readily hangs when the packets get large. Using speed 4000 
and packet size 2000 and channels 1 will tie it up pretty quickly (often 
seems to get through 100+MB though, so I don't think its a single 
buf_packets being exhausted). Again, seems to block indefinitely at the 
loop_iterate() call. With more channels, it still seems to start 
happening when the aggregate packet size is ~2000. Do you see the same 
thing? I'm running an 800 Duron.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




