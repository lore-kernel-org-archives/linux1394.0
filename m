Date: Wed, 14 Oct 2026 11:28:04 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH 0/2] firewire: core: Add kerneldoc for
 transaction-related symbols
Message-ID: <20261014022804.GB627016@sakamocchi.jp>
References: <20261013111509.612518-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20261013111509.612518-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

On Tue, Oct 13, 2026 at 08:15:07PM +0900, Takashi Sakamoto wrote:
> The core provides helper functions and structures for handling outbound
> and inbound asynchronous transactions, but some of the related symbols
> lack sufficient kerneldoc comments.
> 
> Add kerneldoc comments for these symbols and document them in the FireWire
> driver API documentation.
> 
> Takashi Sakamoto (2):
>   firewire: core: add kerneldoc for outbound transaction-related symbols
>   firewire: core: add kerneldoc for inbound transaction-related symbols
> 
>  Documentation/driver-api/firewire.rst |  5 ++
>  drivers/firewire/core-transaction.c   | 39 +++++++-----
>  include/linux/firewire.h              | 89 +++++++++++++++++++++++++--
>  3 files changed, 113 insertions(+), 20 deletions(-)

Applied to for-next branch, with a small fix for __fw_send_request() context.


Regards

Takashi Sakamoto



