Date: Sat, 1 Dec 2012 13:53:20 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 3/3] staging/fwserial: Update TODO file per reviewer
	comments
Message-ID: <20121201135320.6103aa3a@stein>
In-Reply-To: <1354132284-3268-4-git-send-email-peter@hurleysoftware.com>
References: <1354132284-3268-1-git-send-email-peter@hurleysoftware.com>
	<1354132284-3268-4-git-send-email-peter@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux1394-devel@lists.sourceforge.net

On Nov 28 Peter Hurley wrote:
> Pursuant to this review https://lkml.org/lkml/2012/11/12/500
> by Stefan Richter, update the TODO file.
> - Clarify purpose of TODO file
> - Remove firewire item #4. As discussed in this conversation
>   https://lkml.org/lkml/2012/11/13/564 knowing the AR buffer size
>   is not a hard requirement. The required rx buffer size can be
>   determined experimentally.
> - Remove firewire item #5. This was a private note for further
>   experimentation.
> - Change firewire item #1. Change suggested header from uapi header
>   to kernel-only header.
> 
> Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
> ---
>  drivers/staging/fwserial/TODO | 11 +++--------
>  1 file changed, 3 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/staging/fwserial/TODO b/drivers/staging/fwserial/TODO
> index ffe47d1..8dae8fb 100644
> --- a/drivers/staging/fwserial/TODO
> +++ b/drivers/staging/fwserial/TODO
> @@ -1,5 +1,5 @@
> -TODOs
> ------
> +TODOs prior to this driver moving out of staging
> +------------------------------------------------
>  1. Implement retries for RCODE_BUSY, RCODE_NO_ACK and RCODE_SEND_ERROR
>     - I/O is handled asynchronously which presents some issues when error
>       conditions occur.
> @@ -11,14 +11,9 @@ TODOs
>  -- Issues with firewire stack --
>  1. This driver uses the same unregistered vendor id that the firewire core does
>       (0xd00d1e). Perhaps this could be exposed as a define in
> -     firewire-constants.h?
> +     firewire.h?
>  3. Maybe device_max_receive() and link_speed_to_max_payload() should be
>       taken up by the firewire core?
> -4. To avoid dropping rx data while still limiting the maximum buffering,
> -     the size of the AR context must be known. How to expose this to drivers?
> -5. Explore if bigger AR context will reduce RCODE_BUSY responses
> -   (or auto-grow to certain max size -- but this would require major surgery
> -    as the current AR is contiguously mapped)
>  
>  -- Issues with TTY core --
>    1. Hack for alternate device name scheme

Because been asked for,
Acked-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

-- 
Stefan Richter
-=====-===-- ==-- ----=
http://arcgraph.de/sr/



