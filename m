Message-ID: <20050518211527.80439.qmail@web33002.mail.mud.yahoo.com>
From: Joseph Richey <runner_31337@yahoo.com>
Subject: raw1394_start_async_stream help
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 18 14:17:19 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For raw1394_start_async_stream(), what value should be
passed in for the speed parameter. The closest example
I could find was this very old post about the
deprecated raw1394_start_iso_write() which also takes
an unsigned int for a speed. 

http://sourceforge.net/mailarchive/message.php?msg_id=658102

Are the values the same for both? And either way,
wouldn't it be better for raw1394_start_async_stream()
to take a raw1394_iso_speed enumeration or something
rather than a generic unsigned int? Of course, if the
above post has the correct values for speed, then that
enum's values don't line up correctly, so some magic
would have to occur in raw1394_start_async_stream()
before it uses speed.

Joey Richey


__________________________________________________
Do You Yahoo!?
Tired of spam?  Yahoo! Mail has the best spam protection around 
http://mail.yahoo.com 



