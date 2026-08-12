Date: Wed, 12 Aug 2026 19:21:58 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH 3/3] firewire: core: fix memory leak in error path of
 build_tree()
Message-ID: <20260812102158.GA719477@sakamocchi.jp>
References: <20260811120928.700577-1-o-takashi@sakamocchi.jp>
 <20260811120928.700577-4-o-takashi@sakamocchi.jp>
 <bulusztllqkcahb3hvpxw4dan5x5j5cura34swfyqaipujcdqw@wqzxom7bfrh3>
MIME-Version: 1.0
In-Reply-To: <bulusztllqkcahb3hvpxw4dan5x5j5cura34swfyqaipujcdqw@wqzxom7bfrh3>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Abdun Nihaal <nihaal@cse.iitm.ac.in>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Hi,

On Wed, Aug 12, 2026 at 02:35:36PM +0530, Abdun Nihaal wrote:
> On Tue, Aug 11, 2026 at 09:09:28PM +0900, Takashi Sakamoto wrote:
> > In the error path of build_tree(), node instances can remain in the local
> > linked list when the function returns.
> > 
> > Whenever an invalid value is detected in the self ID sequence, each
> > allocated node instance is either an entry in the linked list or an
> > entry in the ports array of its parent node. Therefore, the allocate
> > node instances can be safely released by traversing the linked list from
> > its head.
> > 
> > Release the remaining node instances with for_each_fw_node() before
> > returning to the caller.
> > 
> > Fixes: 3038e353cfaf ("firewire: Add core firewire stack.")
> > Reported-by: Abdun Nihaal <nihaal@cse.iitm.ac.in>
> > Link: https://lore.kernel.org/all/20260727095955.104972-1-nihaal@cse.iitm.ac.in/
> > Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
> 
> Looks good to me. Thanks for fixing this.
> 
> I don't have a proper understanding of how the Firewire topology
> construction happens, and was a bit confused by how the node->color
> is used in the code, that's why I couldn't follow up with the fix.

Yea. How the color member of fw_node/fw_card works was unclear to me too.
Writing some KUnit tests finally brought it to me.

Anyway, thank for your pointing and working for the issue.


Regards

Takashi Sakamoto



