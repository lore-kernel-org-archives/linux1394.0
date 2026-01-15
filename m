Date: Thu, 15 Jan 2026 21:35:23 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH] firewire: ohci: fix index of pages for dma address to
 1394 OHCI IT context
Message-ID: <20260115123523.GA179174@workstation.local>
References: <20260114131729.16133-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20260114131729.16133-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

On Wed, Jan 14, 2026 at 10:17:29PM +0900, Takashi Sakamoto wrote:
> The index of pages for dma address was changed wrongly. This commit
> corrents it.
> 
> Fixes: ef6bdffbb88d ("firewire: core: stop using page private to store DMA mapping address")
> Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
> ---
>  drivers/firewire/ohci.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Applied to for-next branch.


Regards

Takashi Sakamoto



