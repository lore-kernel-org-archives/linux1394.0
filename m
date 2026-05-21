Date: Thu, 21 May 2026 18:45:11 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH 0/3] firewire: core: more code refactoring for cdev layer
Message-ID: <20260521094511.GA638942@sakamocchi.jp>
References: <20260520130840.629934-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20260520130840.629934-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

On Wed, May 20, 2026 at 10:08:37PM +0900, Takashi Sakamoto wrote:
> Hi,
> 
> Some paths could still be refactored to remove redundant paths after
> the previous cdev layer refactoring patchset[1].
> 
> 
> [1] https://lore.kernel.org/lkml/20260501135823.241940-1-o-takashi@sakamocchi.jp/
> 
> 
> Takashi Sakamoto (3):
>   firewire: core: minor code refactoring for case-dependent parameters
>     of iso resources management
>   firewire: core: rename member name for channel mask of isoc resource
>   firewire: core: cancel using delayed work for iso_resource_once
>     management
> 
>  drivers/firewire/core-cdev.c | 29 +++++++++++++----------------
>  1 file changed, 13 insertions(+), 16 deletions(-)

Applied for for-next branch.


Regards

Takashi Sakamoto



