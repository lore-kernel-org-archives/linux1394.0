Date: Wed, 30 May 2007 16:18:30 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [PATCH] firewire: combine bitfield in userspace ABI
Message-ID: <20070530201830.GE4641@redhat.com>
References: <tkrat.357cade7c52747f0@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <tkrat.357cade7c52747f0@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kristian H?gsberg <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

On Wed, May 30, 2007 at 10:11:52PM +0200, Stefan Richter wrote:
> This should reduce the chance of unwanted surprises by different
> compiler implementations.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
> 
> Or make it a single __u32 member and provide 6 get + 6 set macros?
> 
> Index: linux/include/linux/firewire-cdev.h
> ===================================================================
> --- linux.orig/include/linux/firewire-cdev.h
> +++ linux/include/linux/firewire-cdev.h
> @@ -199,9 +199,9 @@ struct fw_cdev_create_iso_context {
>  };
>  
>  struct fw_cdev_iso_packet {
> -	__u16 payload_length;	/* Length of indirect payload. */
> -	__u32 interrupt : 1;	/* Generate interrupt on this packet */
> -	__u32 skip : 1;		/* Set to not send packet at all. */
> +	__u32 payload_length : 16;	/* Length of indirect payload. */
> +	__u32 interrupt : 1;		/* Generate interrupt on this packet */
> +	__u32 skip : 1;			/* Set to not send packet at all. */
>  	__u32 tag : 2;
>  	__u32 sy : 4;
>  	__u32 header_length : 8;	/* Length of immediate header. */

Wouldn't it be better to ditch the bitfields completely in favor of
u8s?  When we use bitfields, we're doomed as soon as we encounter a
compiler that allocates starting at the other end of a word.

			-- JF



