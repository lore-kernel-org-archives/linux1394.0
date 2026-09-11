Date: Sat, 12 Sep 2026 08:46:21 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH] firewire: cdev: Fix FW_CDEV_IOC_CREATE_ISO_CONTEXT
 references in kernel-doc
Message-ID: <20260911234621.GA3306647@sakamocchi.jp>
References: <20260911222807.7673-1-kmehltretter@gmail.com>
MIME-Version: 1.0
In-Reply-To: <20260911222807.7673-1-kmehltretter@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: "Paul E. McKenney" <paulmck@kernel.org>, David Howells <dhowells@redhat.com>, Dave Jones <davej@codemonkey.org.uk>, Arnd Bergmann <arnd@arndb.de>, Michael Kerrisk <mtk@man7.org>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Hi,

On Sat, Sep 12, 2026 at 12:28:07AM +0200, Karl Mehltretter wrote:
> The fw_cdev_event_iso_interrupt and fw_cdev_event_iso_interrupt_mc
> comments refer to FW_CDEV_CREATE_ISO_CONTEXT, but the ioctl is named
> FW_CDEV_IOC_CREATE_ISO_CONTEXT.
> 
> Correct both references. The misspellings were introduced separately
> with the userspace interface documentation and multichannel reception
> support.
> 
> Fixes: 7ada60e36764 ("firewire: Document userspace ioctl interface.")
> Fixes: 872e330e3880 ("firewire: add isochronous multichannel reception")
> Assisted-by: LLM
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
> ---
>  include/uapi/linux/firewire-cdev.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

Applied to for-next branch.


Thanks

Takashi Sakamoto



