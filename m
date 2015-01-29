Date: Thu, 29 Jan 2015 10:41:20 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: core: use correct vendor/model IDs
Message-ID: <20150129104120.7d6b0773@kant>
In-Reply-To: <54C940E0.5090906@ladisch.de>
References: <54C940E0.5090906@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Jan 28 Clemens Ladisch wrote:
> The kernel was using the vendor ID 0xd00d1e, which was inherited from
> the old ieee1394 driver stack.  However, this ID was not registered, and
> invalid.
> 
> Instead, use the vendor/model IDs that are now officially assigned to
> the kernel:
> https://ieee1394.wiki.kernel.org/index.php/IEEE_OUI_Assignments
> 
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>

As far as I understand:  The vendor ID 001f11 is still Openmoko, Inc.'s
vendor ID, registered at IEEE Registration Authority, and the model IDs
023900...0239ff are specifically the Linux kernel's FireWire subsystem's
model IDs, registered at Openmoko.  (IOW it is not generally a "Linux
kernel ID".)

I for one agree to switching to a valid OUI.  However, if we do so, we
almost certainly will break one or another homegrown software or
configuration that keys off of the present vendor or/and model ID.  I
suspect that such breakages will likely be of the kind that affected users
are able to fix locally without too much effort.  If not, we might be able
to help such users with a fix (for example by adding a module parameter to
firewire-core that can be used to revert to the old IDs at startup time).

Does anybody have comments or objections?

> ---
>  drivers/firewire/core-transaction.c |    4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/firewire/core-transaction.c b/drivers/firewire/core-transaction.c
> index 60f6963..99d9d8c7 100644
> --- a/drivers/firewire/core-transaction.c
> +++ b/drivers/firewire/core-transaction.c
> @@ -1271,14 +1271,14 @@ static u32 model_textual_descriptor[3 + 64/4] = {
> 
>  static struct fw_descriptor vendor_id_descriptor = {
>  	.length = ARRAY_SIZE(vendor_textual_descriptor),
> -	.immediate = 0x03d00d1e,
> +	.immediate = 0x03001f11,
>  	.key = 0x81000000,
>  	.data = vendor_textual_descriptor,
>  };
> 
>  static struct fw_descriptor model_id_descriptor = {
>  	.length = ARRAY_SIZE(model_textual_descriptor),
> -	.immediate = 0x17000001,
> +	.immediate = 0x17023901,
>  	.key = 0x81000000,
>  	.data = model_textual_descriptor,
>  };



-- 
Stefan Richter
-=====-===== ---= ===-=
http://arcgraph.de/sr/



