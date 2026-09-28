Date: Tue, 29 Sep 2026 07:57:32 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH 0/3] firewire: core/cdev: use kzalloc_flex() to allocate
 structure with flexible array
Message-ID: <20260928225732.GB25983@sakamocchi.jp>
References: <20260928125718.50974-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20260928125718.50974-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

On Mon, Sep 28, 2026 at 09:57:14PM +0900, Takashi Sakamoto wrote:
> Hi,
> 
> Some structures are defined with a trailing flexible array member to store
> data. kmalloc_flex() and its variants are useful for allocating these
> structures.
> 
> This series replaces kmalloc() with kzalloc_flex() where appropriate.
> 
> Takashi Sakamoto (3):
>   firewire: core: use kzalloc_flex() to allocate structure with quadlet
>     array
>   firewire: cdev: use kzalloc_flex() to allocate structure with quadlet
>     array
>   firewire: cdev: use kzalloc_flex() to allocate structure with byte
>     array
> 
>  drivers/firewire/core-cdev.c        | 11 ++++++-----
>  drivers/firewire/core-transaction.c |  4 ++--
>  2 files changed, 8 insertions(+), 7 deletions(-)

Applied to for-next branch.


Regards

Takashi Sakamoto



