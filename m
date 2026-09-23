Date: Wed, 23 Sep 2026 09:25:33 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH] firewire: cdev: fix back-transition for
 iso_resource_auto client resource
Message-ID: <20260923002533.GB199647@sakamocchi.jp>
References: <20260922132639.191593-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20260922132639.191593-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

On Tue, Sep 22, 2026 at 10:26:39PM +0900, Takashi Sakamoto wrote:
> The todo member of iso_resource_auto structure represents the state of the
> client resource and normally transitions in the following order:
> 
>     ISO_RES_AUTO_ALLOC -> ISO_RES_AUTO_REALLOC -> ISO_RES_AUTO_DEALLOC
> 
> However, concurrent access from the work item and the file descriptor
> release function can cause the state to transition backwards from
> ISO_RES_AUTO_DEALLOC to ISO_RES_AUTO_REALLOC.
> 
> Prevent the back-transition by checking the current state before
> updating it in the work item.
> 
> Fixes: fcabbf40fae5 ("firewire: core: move allocation/reallocation paths into specific branch after isoc resource management in cdev")
> Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
> ---
>  drivers/firewire/core-cdev.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)

Applied to for-linus branch.


Regards

Takashi Sakamoto



