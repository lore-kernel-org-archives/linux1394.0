Message-ID: <3E2D961C.7040700@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: two iso questions
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 21 10:50:01 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

iso_stop, iso_shutdown, destroy_handle. Do all three need to be called 
in order to terminate all xmission on that handle? What order?

My main thread initializes two handles, one for multi-channel reception, 
the other for transmission. Then two threads are spawned, one to 
loop_iterate() on the recieve, the other to loop_iterate() on the 
transmit. Will I need to do the poll thing to keep that safe? OR will it 
be fine?

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




