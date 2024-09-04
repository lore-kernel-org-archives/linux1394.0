Date: Wed, 4 Sep 2024 19:14:32 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH] firewire: ohci: obsolete direct usage of
 printk_ratelimit()
Message-ID: <20240904101432.GA437448@workstation.local>
References: <20240903101523.317110-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20240903101523.317110-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

On Tue, Sep 03, 2024 at 07:15:23PM +0900, Takashi Sakamoto wrote:
> A commit 77006a0a8282 ("ratelimit: add comment warning people off
> printk_ratelimit()") has already deprecated printk_ratelimit().
> 
> This commit uses alternative functions to obsolete its usage.
> 
> Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
> ---
>  drivers/firewire/ohci.c | 9 +++------
>  1 file changed, 3 insertions(+), 6 deletions(-)

Applied to for-next branch.


Regards

Takashi Sakamoto



