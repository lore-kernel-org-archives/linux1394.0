Message-ID: <59ad55d30707311211p3c303a30rfe76775b1e756b8d@mail.gmail.com>
Date: Tue, 31 Jul 2007 15:11:33 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH] firewire: fw-core: shrink the init function
In-Reply-To: <tkrat.77d622bd3156e3d7@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.547ee89000c481c3@s5r6.in-berlin.de>
	<59ad55d30707311027s6c0b6acaoc96d93aee17d463d@mail.gmail.com>
	<tkrat.77d622bd3156e3d7@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

On 7/31/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
...
> What about this?
>
> --- linux-2.6.22-rc5.orig/drivers/firewire/fw-transaction.c
> +++ linux-2.6.22-rc5/drivers/firewire/fw-transaction.c
> @@ -886,19 +886,12 @@ static int __init fw_core_init(void)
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
> +       BUG_ON(
> +           fw_core_add_address_handler(&topology_map,
> +                                       &topology_map_region) < 0 ||
> +           fw_core_add_address_handler(&registers, &registers_region) < 0 ||
> +           fw_core_add_descriptor(&vendor_id_descriptor) < 0 ||
> +           fw_core_add_descriptor(&model_id_descriptor) < 0);
>
>         return 0;
>  }
>
>
> Of course it's marked __init, thus thrown away right after the module
> was loaded AFAIK.  I.e. looks count more than object size here.  Maybe
> the original code is it then.

I guess it's the big chained || expression that I don't like.  If
you're worried that one of the functions might return > 0 and thus
cancel the negative return value of a failing function in my approach,
we could do ret |= b(); instead and test for <0 at the end.  But
that's still a bit obscure...  I dunno.  If you don't like the ret |=
b(); approach, let's just stick with the original code.

Kristian



