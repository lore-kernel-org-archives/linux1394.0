From: Olaf Hering <olh@suse.de>
Subject: Re: missing delay during driver initialization
Message-ID: <20030423194310.C13056@suse.de>
References: <20030423162520.GB18353@suse.de> <NDBBLGIKBJENLAMOLFHGMEGLBOAB.mknecht@controlnet.com> <20030423171823.GW354@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030423171823.GW354@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 23 10:44:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Mark Knecht <mknecht@controlnet.com>, linux1394-devel@lists.sourceforge.net

 On Wed, Apr 23, Ben Collins wrote:

> Not sure we have a way around this. Can people use USB storage as a root
> device?

How does USB matter here?

Is there a way for the nodemgr to check when the FW bus init is done? If
so, it must wait up to N seconds for this condition and then proceed
(to avoid deadlocks). sbp2 should be able to login and we have the
missing feature.
It can take up to 4 seconds, this line in modules.conf avoids login
failures with my drives:

post-install ohci1394 sleep 2

But adding a hardcoded delay is obviously not the correct solution.


Gruss Olaf

-- 
USB is for mice, FireWire is for men!



