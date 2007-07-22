Date: Sun, 22 Jul 2007 03:15:25 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/2] prepare multi-LU support in fw-sbp2
Message-ID: <tkrat.0067ce07fadea8ae@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>

I've got 2/3rds done to let fw-sbp2 catch up with sbp2 WRT support of
targets which feature multiple logical units in one unit directory.
I thought I already show my unfinished work.

1/2 firewire: fw-sbp2: use one Scsi_Host for all targets

2/2 firewire: fw-sbp2: split logical unit data from target data

3/2 firewire: fw-sbp2: add support for multiple logical units per target

Well, patch 3/2 is still missing but it's not much work anymore.

The patches apply to 2.6.22 plus some firewire updates; application onto
latest git will probably give some trivial rejects.
-- 
Stefan Richter
-=====-=-=== -=== =-==-
http://arcgraph.de/sr/




