From: Dan Maas <dmaas@maasdigital.com>
Message-ID: <20030105202132.A13244@morpheus>
Mime-Version: 1.0
Subject: (no subject)
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan  5 17:22:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

Hi Ben - Manfred and I agree that removing the old iso API was a bit
premature since pcilynx does not support rawiso yet. We need to back
out the very last changes to both ieee1394 and libraw1394 (rev 735 and
99, respectively). What is the best way to do this in SVN?

Thanks,
Dan



