From: Hugo Villeneuve <hugo@hugovil.com>
Subject: [libiec61883] amdtp receive using the rawiso API
Message-id: <20041205232033.748587fa.hugo@hugovil.com>
MIME-version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec  5 20:24:10 2004
Content-type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dan@dennedy.org
Cc: linux1394-devel@lists.sourceforge.net

Hi Dan,

	My audio recording device doesn't work anymore when using r35 of libiec61883, which has been converted to use the rawiso API. Basically, the problem I'm having is that the AM824 label is 0xFF, instead of 0x40 (or 0x40 to 0x42). I will investigate more and keep you informed on that.

	Hugo.


-- 
------------------
 Hugo Villeneuve

 hugo@hugovil.com
 www.hugovil.com
------------------



