Date: Sun, 16 Nov 2025 21:30:11 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH] firewire: core: fix to update generation field in
 topology map
Message-ID: <20251116123011.GA646745@workstation.local>
References: <20251114144421.415278-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20251114144421.415278-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

On Fri, Nov 14, 2025 at 11:44:21PM +0900, Takashi Sakamoto wrote:
> The generation field of topology map is updated after initialized by zero.
> The updated value of generation field is always zero, and is against
> specification.
> 
> This commit fixes the bug.
> 
> Fixes: 7d138cb269db ("firewire: core: use spin lock specific to topology map")
> Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
> ---
>  drivers/firewire/core-topology.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)

Applied to for-linus branch.


Regards

Takashi Sakamoto



