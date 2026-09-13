Date: Sun, 13 Sep 2026 16:52:32 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH] firewire: ohci: obsolete flushing field in at_context
 structure
Message-ID: <20260913075232.GA129893@sakamocchi.jp>
References: <20260912032219.3379821-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20260912032219.3379821-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

On Sat, Sep 12, 2026 at 12:22:19PM +0900, Takashi Sakamoto wrote:
> The flushing field in the at_context structure is used for the internal
> branches in handle_at_packet(). This field is enabled in
> at_context_flush() when either handling the selfIDComplete event in
> the threadedIRQ handler or calling the .remove callback of the PCI
> device.
> 
> In these two flushing cases, the pointer to the work structure retrieved
> by current_work() should be different from the one in the at_context
> structure. Replacing the flushing field with a work structure check is
> preferable since the branching can be self-contained without relying on an
> external flag.
> 
> Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
> ---
>  drivers/firewire/ohci.c | 11 +++++------
>  1 file changed, 5 insertions(+), 6 deletions(-)

Applied to for-next branch.


Regards

Takashi Sakamoto



