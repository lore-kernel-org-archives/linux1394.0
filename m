Date: Mon, 19 Sep 2011 09:23:15 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 1/2] firewire: ohci: TSB41BA3D support tweaks
Message-ID: <20110919092315.2f9ab88f@stein>
In-Reply-To: <20110919001737.37bf9907@stein>
References: <1315859033-9440-1-git-send-email-stephan@gatzka.org>
	<20110917153422.6b7cf445@stein> <20110919001737.37bf9907@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephan Gatzka <stephan@gatzka.org>
Cc: linux1394-devel@lists.sourceforge.net

On Sep 19 Stefan Richter wrote:
> + * FIXME:  How to determine the selfID.i flag?

Local config ROM changes which for example happen when firewire-net is
loaded remain undetected without this flag, AFAICT.

Perhaps we need to add a bit in struct fw_ohci which is set by
ohci_update_phy_reg if IBR or ISBR is written and cleared by
bus_reset_work, serialized by phy_reg_mutex.  This does not guarantee that
selfID.i appears in the correct generation, but it will at least show up
at all.

Another possibility --- check the i flag of all remote selfIDs and set the
local ones' flag if none was found --- won't work too well because it may
produce false negatives.
-- 
Stefan Richter
-=====-==-== =--= =--==
http://arcgraph.de/sr/



