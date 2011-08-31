Date: Wed, 31 Aug 2011 22:06:47 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] fireware: ohci: add no msi quirk for o2micro controller
Message-ID: <20110831220647.37140efe@stein>
In-Reply-To: <1314758746-5254-1-git-send-email-ming.lei@canonical.com>
References: <1314758746-5254-1-git-send-email-ming.lei@canonical.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ming.lei@canonical.com
Cc: linux1394-devel@lists.sourceforge.net

On Aug 31 ming.lei@canonical.com wrote:
> This patch fixes the bug reported in the link below:
> 
> 	https://bugs.launchpad.net/ubuntu/+source/linux/+bug/801719

Thanks for posting; I missed to subscribe to the bug and lost sight of it.

I will send the patch upstream soon.  Meanwhile I asked the controller
owners at the bug to test whether we also need the QUIRK_CYCLE_TIMER bit
for this device; hopefully one of them can check it for us.
-- 
Stefan Richter
-=====-==-== =--- =====
http://arcgraph.de/sr/



