Date: Tue, 29 Jan 2013 09:08:17 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] staging/fwserial: Fix endian issue in unit directory.
Message-ID: <20130129090817.188c85d5@stein>
In-Reply-To: <510744CA.5030109@linux-ipv6.org>
References: <510744CA.5030109@linux-ipv6.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
Cc: linux1394-devel@lists.sourceforge.net

On Jan 29 YOSHIFUJI Hideaki wrote:
> Signed-off-by: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
> ---
>  drivers/staging/fwserial/fwserial.c |   10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/drivers/staging/fwserial/fwserial.c b/drivers/staging/fwserial/fwserial.c
> index d03a7f5..0234d76 100644
> --- a/drivers/staging/fwserial/fwserial.c
> +++ b/drivers/staging/fwserial/fwserial.c
> @@ -2513,14 +2513,24 @@ static struct fw_driver fwserial_driver = {
>  #define FW_ROM_DESCRIPTOR(ofs)	(((CSR_LEAF | CSR_DESCRIPTOR) << 24) | (ofs))
>  
>  struct fwserial_unit_directory_data {
> +#ifdef __LITTLE_ENDIAN
>  	u16	crc;
>  	u16	len;
> +#else
> +	u16	len;
> +	u16	crc;
> +#endif
>  	u32	unit_specifier;
>  	u32	unit_sw_version;
>  	u32	unit_addr_offset;
>  	u32	desc1_ofs;
> +#ifdef __LITTLE_ENDIAN
>  	u16	desc1_crc;
>  	u16	desc1_len;
> +#else
> +	u16	desc1_len;
> +	u16	desc1_crc;
> +#endif
>  	u32	desc1_data[5];
>  } __packed;
>  

Nope, this should have been an array of u32 from the beginning.  There is
no need to start messing around with #ifdef here.
-- 
Stefan Richter
-=====-===-= ---= ===-=
http://arcgraph.de/sr/



