Message-ID: <59ad55d30707311027s6c0b6acaoc96d93aee17d463d@mail.gmail.com>
Date: Tue, 31 Jul 2007 13:27:50 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH] firewire: fw-core: shrink the init function
In-Reply-To: <tkrat.547ee89000c481c3@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.547ee89000c481c3@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

On 7/28/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> by 208 bytes on x86-64, 112 bytes on i586.
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>  drivers/firewire/fw-transaction.c |   17 ++++-------------
>  1 file changed, 4 insertions(+), 13 deletions(-)
>
> Index: linux/drivers/firewire/fw-transaction.c
> ===================================================================
> --- linux.orig/drivers/firewire/fw-transaction.c
> +++ linux/drivers/firewire/fw-transaction.c
> @@ -886,19 +886,10 @@ static int __init fw_core_init(void)
>                 return fw_cdev_major;
>         }
>
> -       retval = fw_core_add_address_handler(&topology_map,
> -                                            &topology_map_region);
> -       BUG_ON(retval < 0);
> -
> -       retval = fw_core_add_address_handler(&registers,
> -                                            &registers_region);
> -       BUG_ON(retval < 0);
> -
> -       /* Add the vendor textual descriptor. */
> -       retval = fw_core_add_descriptor(&vendor_id_descriptor);
> -       BUG_ON(retval < 0);
> -       retval = fw_core_add_descriptor(&model_id_descriptor);
> -       BUG_ON(retval < 0);
> +       BUG_ON(fw_core_add_address_handler(&topology_map, &topology_map_region)
> +           || fw_core_add_address_handler(&registers, &registers_region)
> +           || fw_core_add_descriptor(&vendor_id_descriptor)
> +           || fw_core_add_descriptor(&model_id_descriptor));
>
>         return 0;
>  }

Ugh, I think readability takes a hit here... maybe we could do something like:

    retval = a();
    retval += b();
    retval += c();
    BUG_ON(retval < 0);

Kristian



