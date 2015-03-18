Date: Wed, 18 Mar 2015 08:27:26 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] libraw1394: align fw_handle buffer for 64-bit access
Message-ID: <20150318082726.5f23aa17@kant>
In-Reply-To: <1424002819-28555-1-git-send-email-aaro.koskinen@iki.fi>
References: <1424002819-28555-1-git-send-email-aaro.koskinen@iki.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Aaro Koskinen <aaro.koskinen@iki.fi>
Cc: linux1394-devel@lists.sourceforge.net

On Feb 15 Aaro Koskinen wrote:
> Align fw_handle buffer for 64-bit access. This fixes SIGBUS on SPARC
> when capturing DV stream with "dvgrab".
> 
> Signed-off-by: Aaro Koskinen <aaro.koskinen@iki.fi>
> ---
>  src/fw.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/src/fw.h b/src/fw.h
> index 0a079c7..f7daf07 100644
> --- a/src/fw.h
> +++ b/src/fw.h
> @@ -131,7 +131,7 @@ struct fw_handle {
>  		struct fw_cdev_iso_packet *packets;
>  	} iso;
>  
> -	char buffer[BUFFER_SIZE];
> +	__u64 buffer[BUFFER_SIZE / sizeof(__u64)];
>  };
>  typedef struct fw_handle *fw_handle_t;

Thanks for the patch.  Indeed, fw_handle.buffer needs at least the same
alignment as for example struct fw_cdev_event_ instances, i.e. 64 bit.
Curious that it wasn't already aligned that way, following directly after
the member struct fw_cdev_iso_packet *packets within struct fw_handle.

I should commit this sometime soon (as well as some other libraw1394
patches that have already been posted quite some time ago...).
-- 
Stefan Richter
-=====-===== --== =--=-
http://arcgraph.de/sr/



