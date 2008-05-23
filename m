Message-ID: <4836E877.9080501@s5r6.in-berlin.de>
Date: Fri, 23 May 2008 17:53:27 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Making raw1394 write() and ioctl() preemptible
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Dan and all,

as the "BKL pushdown" interlude revealed, raw1394 ioctl() and write() 
are unsafe for concurrent accesses to the same struct file.  It has 
always been strongly recommended that a libraw1394 handle is only 
accessed by a single thread in a program, therefore this hasn't been a 
problem for those who followed that advice.  But I think it is 
nevertheless worth to fix it because all sorts of corruption (I suspect 
kernel resource leaks for example) could be caused if the client can 
race with itself.

What is preferable in your opinion:

   - Block an attempted fi->state change or fi->iso_state change while
     another state change on the same fi is in progress.
Or
   - Fail an attempted fi->state change or fi->iso_state change with
     EAGAIN or something like that if another state change on the same fi
     is in progress.

Right now I believe either of these will be straightforward to implement.
-- 
Stefan Richter
-=====-==--- -=-= =-===
http://arcgraph.de/sr/



