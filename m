Date: Wed, 3 Sep 2008 19:32:15 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [stable] [stable patch 1/4] ieee1394: limit early node speed to
	host interface speed
In-Reply-To: <20080903162522.GA26392@kroah.com>
Message-ID: <tkrat.567f931e5f7a8de1@s5r6.in-berlin.de>
References: <tkrat.a20f41282e654479@s5r6.in-berlin.de>
	<20080903162522.GA26392@kroah.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Greg KH <greg@kroah.com>
Cc: linux1394-devel@lists.sourceforge.net, stable@kernel.org

On  3 Sep, Greg KH wrote:
> For some reason I only ended up with patches 1, 3, and 4 in this series.
> And I can't apply 3 to 2.6.26.y as it has conflicts, I'm guessing
> because I don't have patch 2.
> 
> Care to resend all 4 of these again?

I will reply with the 4 patches (dropping Cc: linux1394-devel).
If something goes wrong again (spammy patch subject?), please fetch the
files
    703-ieee1394-limit-early-node-speed-to-host-interface-speed.patch
    756-ieee1394-regression-in-2_6_25-updates-should-happen-before-probes.patch
    757-ieee1394-dont-drop-nodes-during-bus-reset-series.patch
    758-ieee1394-sbp2-let-nodemgr-retry-node-updates-during-bus-reset-series.patch
at http://user.in-berlin.de/~s5r6/linux1394/pending/stable/.
-- 
Stefan Richter
-=====-==--- =--= ---==
http://arcgraph.de/sr/




