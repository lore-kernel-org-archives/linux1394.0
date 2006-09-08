Date: Fri, 8 Sep 2006 02:05:24 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/2] ieee1394: ohci1394: more baby steps towards working
	suspend/resume
Message-ID: <tkrat.9829daf8d3f99f22@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Benjamin Herrenschmidt <benh@kernel.crashing.org>, Bernhard Kaindl <bkaindl@ffii.org>, Pavel Machek <pavel@ucw.cz>

Yet more experiments with ohci1394's suspend and resume hooks:
 - ieee1394: ohci1394: set power state of firewire host during suspend
 - ieee1394: ohci1394: check for errors in suspend or resume
TODO: Merge Bernhard's recent patch which actually does something.
-- 
Stefan Richter
-=====-=-==- =--= -=---
http://arcgraph.de/sr/




