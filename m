Date: Sat, 16 Feb 2008 16:24:43 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: New branch in linux1394-2.6.git for -mm
Message-ID: <tkrat.0de17d6cc3ff38b3@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Andrew,

please switch your scripts from linux1394-2.6.git:master to
linux1394-2.6.git:for-mm for firewire and ieee1394 updates from now on.
I.e. the URL to pull from becomes

    master.kernel.org:/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git for-mm
or
    git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git for-mm

This will allow me to differentiate between master for other firewire
developers, for-next for Stephen's new linux-next tree, and for-mm for
the weird stuff. ;-)

Thanks,
-- 
Stefan Richter
-=====-==--- --=- =----
http://arcgraph.de/sr/




