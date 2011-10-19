Date: Wed, 19 Oct 2011 13:25:36 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: ack-busy handling for old Panasonic-based camcorders
Message-ID: <20111019132536.4aa84f05@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>, linux1394-devel@lists.sourceforge.net

Hi Dan,

to follow-up on the discussion in August, I finally (a) refreshed the
earlier libraw1394 patch which adds ack-busy retries to all blocking
transaction APIs, (b) wrote alternative patches for libiec61883 and
libavc1394/librom1394 which only increase the retry delays that are
already present at these higher levels.

I am sending these 1 versus 2 patches in replies to this posting.  Shall I
commit the former patch to libraw1394, or would you rather take the latter
two into libiec61883 and libavc1394/librom1394?
-- 
Stefan Richter
-=====-==-== =-=- =--==
http://arcgraph.de/sr/



