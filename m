Message-ID: <546C9F59.2050507@sakamocchi.jp>
Date: Wed, 19 Nov 2014 22:47:05 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: core: document fw_csr_string's truncation of
	long strings
References: <20141119115200.69e074f4@kant>
In-Reply-To: <20141119115200.69e074f4@kant>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Nov 19 2014 19:52, Stefan Richter wrote:
> fw_csr_string() truncates and terminates target strings like strlcpy()
> does.  Unlike strlcpy(), it returns the target strlen, not the source
> strlen, hence users of fw_csr_string() are unable to detect truncation.
> 
> Point this behavior out in the kerneldoc comment.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Reviewed-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>

> ---
>  drivers/firewire/core-device.c |    3 +++
>  1 file changed, 3 insertions(+)
> 
> --- a/drivers/firewire/core-device.c
> +++ b/drivers/firewire/core-device.c
> @@ -107,22 +107,25 @@ static int textual_leaf_to_string(const
>  }
>  
>  /**
>   * fw_csr_string() - reads a string from the configuration ROM
>   * @directory:	e.g. root directory or unit directory
>   * @key:	the key of the preceding directory entry
>   * @buf:	where to put the string
>   * @size:	size of @buf, in bytes
>   *
>   * The string is taken from a minimal ASCII text descriptor leaf after
>   * the immediate entry with @key.  The string is zero-terminated.
> + * An overlong string is silently truncated such that it and the
> + * zero byte fit into @size.
> + *
>   * Returns strlen(buf) or a negative error code.
>   */
>  int fw_csr_string(const u32 *directory, int key, char *buf, size_t size)
>  {
>  	const u32 *leaf = search_leaf(directory, key);
>  	if (!leaf)
>  		return -ENOENT;
>  
>  	return textual_leaf_to_string(leaf, buf, size);
>  }
>  EXPORT_SYMBOL(fw_csr_string);




