Date: Tue, 17 Apr 2012 23:08:11 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 3/6] firewire: move rcode_string() to core
Message-ID: <20120417230811.6d5ef10b@stein>
In-Reply-To: <4F85A562.8060002@ladisch.de>
References: <4F85A4CB.5050204@ladisch.de>
	<4F85A562.8060002@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sf.net

On Apr 11 Clemens Ladisch wrote:
> There is nothing audio-specific about the rcode_string() helper, so move
> it from snd-firewire-lib into firewire-core to allow other code to use it.
> 
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> ---
>  drivers/firewire/core-transaction.c |   26 ++++++++++++++++++++++++++
>  include/linux/firewire.h            |    1 +
>  sound/firewire/lib.c                |   28 +---------------------------
>  sound/firewire/lib.h                |    1 -
>  4 files changed, 28 insertions(+), 28 deletions(-)

This is missing an rcode_string -> fw_rcode_string conversion in
sound/firewire/cmp.c.  I did not notice this until now because at first I
only quilt-imported the patch on top of a patch series which includes

  "ALSA: firewire: extend snd_fw_transaction()"

from alsa-kprivate.git firewire-kernel-streaming.

The amended "firewire: move rcode_string() to core" and the rest of the
series have been pushed to linux1394.git master and for-next now.
-- 
Stefan Richter
-=====-===-- -=-- =---=
http://arcgraph.de/sr/

