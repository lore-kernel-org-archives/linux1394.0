Date: Thu, 19 Jun 2025 08:47:30 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH] firewire: core: minor code refactoring to localize table
 of gap count
Message-ID: <20250618234730.GA518121@workstation.local>
References: <20250617004320.477421-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20250617004320.477421-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

On Tue, Jun 17, 2025 at 09:43:20AM +0900, Takashi Sakamoto wrote:
> The table for gap count is accessed by a single function. In this case,
> it can be localized to the function.
> 
> Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
> ---
>  drivers/firewire/core-card.c | 7 +++----
>  1 file changed, 3 insertions(+), 4 deletions(-)

Applied to for-next branch.


Thanks

Takashi Sakamoto



