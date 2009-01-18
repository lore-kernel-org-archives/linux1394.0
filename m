Date: Sun, 18 Jan 2009 19:41:54 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: linux1394-2.6.git note
Message-ID: <tkrat.c6796e8b52c2d432@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi list,

in case somebody regularly pulls from kernel.org's linux1394-2.6.git:
I just discarded some history.
  - branch 'test' deleted; the stable branch 'cdev' contains its
    history now
  - branches 'firedtv' branch rebuilt; a part of its former history
    contained an arcane build bug.  It's now based on v2.6.29-rc2.
  - branches 'for-next' and 'master' rebuilt because of firedtv;
    hence they also contain v2.6.29-rc2 now.
-- 
Stefan Richter
-=====-==--= ---= =--=-
http://arcgraph.de/sr/




