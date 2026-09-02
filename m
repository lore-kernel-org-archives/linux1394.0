Date: Thu, 3 Sep 2026 08:58:33 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH] firewire: core: fix wrong git hash in code comment
Message-ID: <20260902235833.GA2393579@sakamocchi.jp>
References: <20260901134921.2386739-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20260901134921.2386739-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Hi,

On Tue, Sep 01, 2026 at 10:49:21PM +0900, Takashi Sakamoto wrote:
> When refactoring device quirk code, the wrong git hash from my local
> repository slipped into the common header.
> 
> Fixes: 5a43dc9f4ee0 ("firewire: core: detect device quirk when reading configuration ROM")
> Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
> ---
>  include/linux/firewire.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Applied to for-next branch.


Regards

Takashi Sakamoto



