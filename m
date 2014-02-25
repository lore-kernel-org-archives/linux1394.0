Date: Tue, 25 Feb 2014 01:29:36 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 3/5] firewire: core: Hold card->lock for entire topology
	change
Message-ID: <20140225012936.6c45cdd5@stein>
In-Reply-To: <1393278115-4269-4-git-send-email-peter@hurleysoftware.com>
References: <1393278115-4269-1-git-send-email-peter@hurleysoftware.com>
	<1393278115-4269-4-git-send-email-peter@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Feb 24 Peter Hurley wrote:
> If bus generation(s) have been skipped, the topology is
> torn down then rebuilt. The card->lock is needlessly dropped
> and reacquired after the teardown.
> 
> Refactor fw_destroy_nodes() into __fw_destroy_nodes() for
> callers already holding card->lock. Claim card->lock only
> once in fw_core_handle_bus_reset().

OK.
-- 
Stefan Richter
-=====-====- --=- ==--=
http://arcgraph.de/sr/



