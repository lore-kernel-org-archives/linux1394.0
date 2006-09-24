Date: Sun, 24 Sep 2006 11:43:08 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/2] ieee1394: ohci1394: save/restore IEEE 1394 state in
	suspend/resume
In-Reply-To: <Pine.LNX.4.64.0609061417580.32750@ffii.org>
Message-ID: <tkrat.14db1dad69489909@s5r6.in-berlin.de>
References: <20060627200745.771284000@localhost>
	<20060627201539.350588000@localhost>
	<44A1AC3D.6080801@s5r6.in-berlin.de>
	<Pine.LNX.4.64.0608250010080.29016@jbgna.fhfr.qr>
	<Pine.LNX.4.64.0609061417580.32750@ffii.org>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Here comes a version of Bernhard's patch which is updated to the latest
driver code, plus a minor cleanup of my previous patch + Bernhard's
patch.

Bernhard, you mentioned you get an oops if video1394 or dv1394 aren't
unloaded before suspend. Does this only happen with your patch (which
would be a regression) or does this also happen without it?

Thanks,
-- 
Stefan Richter
-=====-=-==- =--= ==---
http://arcgraph.de/sr/




