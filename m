Date: Sat, 12 Sep 2026 08:51:46 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH] firewire: core: remove unused link field in fw_packet
 structure
Message-ID: <20260911235146.GA3309171@sakamocchi.jp>
References: <20260911141602.3288806-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20260911141602.3288806-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

On Fri, Sep 11, 2026 at 11:16:02PM +0900, Takashi Sakamoto wrote:
> The link field in fw_packet structure has never been used since it was
> added.
> 
> Fixes: 3038e353cfaf ("firewire: Add core firewire stack.")
> Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
> ---
>  include/linux/firewire.h | 1 -
>  1 file changed, 1 deletion(-)

Applied to for-next branch.


Regards

Takashi Sakamoto



