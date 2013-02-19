Date: Tue, 19 Feb 2013 10:15:02 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH linux-next v2] firewire: fw_device_init: 'minor' may be
	used uninitialized
Message-ID: <20130219101502.18a51c0b@stein>
In-Reply-To: <1361222676-113069-1-git-send-email-tim.gardner@canonical.com>
References: <1361222343-112898-1-git-send-email-tim.gardner@canonical.com>
	<1361222676-113069-1-git-send-email-tim.gardner@canonical.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Tim Gardner <tim.gardner@canonical.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Feb 18 Tim Gardner wrote:
> 'firewire: convert to idr_alloc()' accidentally orphaned 'minor'.
[...]
> If this patch is correct, then it also ought to go to stable
> if it misses 3.8 final.

"firewire: convert to idr_alloc()" is pending for merge after 3.8/
before 3.9-rc1, IOW 3.8 is not affected.  (I notified akpm who handles the
faulty patch.)
-- 
Stefan Richter
-=====-===-= --=- =--==
http://arcgraph.de/sr/



