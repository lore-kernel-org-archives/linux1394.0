From: Ben Collins <bcollins@debian.org>
Subject: Re: Fix for furthur "no tlabel match" problems
Message-ID: <20050519191040.GA23507@phunnypharm.org>
References: <60708.71.240.242.38.1116373028.squirrel@71.240.242.38>
Mime-Version: 1.0
In-Reply-To: <60708.71.240.242.38.1116373028.squirrel@71.240.242.38>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 23 11:04:58 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Benjamin Kojm Stuhl <bks24@cornell.edu>
Cc: linux1394-devel@lists.sourceforge.net

Patch looks pretty good. Simpler, and I'm guessing correct. I feel more
comfortable with this than a blanker workaround.

On Tue, May 17, 2005 at 07:37:08PM -0400, Benjamin Kojm Stuhl wrote:
> I apologize for jumping in without much background on the topic, but
> changes like this always make me nervious... anyways, I locally undid this
> change and put in some debug printfs, and I wonder if the root problem is
> actually that the timeout calculation in csr.c:calculate_expire() is
> incorrect. If I replace the entire calculation with
> 
> csr->expire = msecs_to_jiffies((csr->split_timeout_hi & 0x07) * 1000 +
> ((csr->split_timeout_lo >> 19) * 8));
> 
> (which should be correct, if I understood the comment correctly), I get a
> very different number (csr->expire = 6400 vs. 97 with the current
> calculation) and no "no tlabel match" errors or prematurely expired
> packets. Here's the patch (apply with -p1) (also attached, in case
> Cornell's webmail mangles the whitespace):
> 
> Index: ieee1394/ieee1394_core.c
> ===================================================================
> --- ieee1394/ieee1394_core.c	(revision 1284)
> +++ ieee1394/ieee1394_core.c	(working copy)
> @@ -520,10 +520,7 @@
> 
>  	if (!packet->no_waiter || packet->expect_response) {
>  		atomic_inc(&packet->refcnt);
> -		/* Set the initial "sendtime" to 10 seconds from now, to
> -		   prevent premature expiry.  If a packet takes more than
> -		   10 seconds to hit the wire, we have bigger problems :) */
> -		packet->sendtime = jiffies + 10 * HZ;
> +		packet->sendtime = jiffies;
>  		skb_queue_tail(&host->pending_packet_queue, packet->skb);
>  	}
> 
> Index: ieee1394/csr.c
> ===================================================================
> --- ieee1394/csr.c	(revision 1284)
> +++ ieee1394/csr.c	(working copy)
> @@ -160,21 +160,12 @@
>   */
>  static inline void calculate_expire(struct csr_control *csr)
>  {
> -	unsigned long units;
> +	unsigned long msecs;
> 
> -	/* Take the seconds, and convert to units */
> -	units = (unsigned long)(csr->split_timeout_hi & 0x07) << 13;
> +	msecs = (csr->split_timeout_hi & 0x07) * 1000 + (csr->split_timeout_lo
> >> 19) * 8;
> +	csr->expire = msecs_to_jiffies(msecs);
> 
> -	/* Add in the fractional units */
> -	units += (unsigned long)(csr->split_timeout_lo >> 19);
> -
> -	/* Convert to jiffies */
> -	csr->expire = (unsigned long)(units * HZ) >> 13UL;
> -
> -	/* Just to keep from rounding low */
> -	csr->expire++;
> -
> -	HPSB_VERBOSE("CSR: setting expire to %lu, HZ=%u", csr->expire, HZ);
> +	HPSB_VERBOSE("CSR: setting expire to %lu, (%lu msecs)", csr->expire,
> msecs);
>  }
> 
> 
> 
> 
> Is this reasonable, or am I way off-base?
> 
> -- BKS
> Index: ieee1394/ieee1394_core.c
> ===================================================================
> --- ieee1394/ieee1394_core.c	(revision 1284)
> +++ ieee1394/ieee1394_core.c	(working copy)
> @@ -520,10 +520,7 @@
>  
>  	if (!packet->no_waiter || packet->expect_response) {
>  		atomic_inc(&packet->refcnt);
> -		/* Set the initial "sendtime" to 10 seconds from now, to
> -		   prevent premature expiry.  If a packet takes more than
> -		   10 seconds to hit the wire, we have bigger problems :) */
> -		packet->sendtime = jiffies + 10 * HZ;
> +		packet->sendtime = jiffies;
>  		skb_queue_tail(&host->pending_packet_queue, packet->skb);
>  	}
>  
> Index: ieee1394/csr.c
> ===================================================================
> --- ieee1394/csr.c	(revision 1284)
> +++ ieee1394/csr.c	(working copy)
> @@ -160,21 +160,12 @@
>   */
>  static inline void calculate_expire(struct csr_control *csr)
>  {
> -	unsigned long units;
> +	unsigned long msecs;
>  
> -	/* Take the seconds, and convert to units */
> -	units = (unsigned long)(csr->split_timeout_hi & 0x07) << 13;
> +	msecs = (csr->split_timeout_hi & 0x07) * 1000 + (csr->split_timeout_lo >> 19) * 8;
> +	csr->expire = msecs_to_jiffies(msecs);
>  
> -	/* Add in the fractional units */
> -	units += (unsigned long)(csr->split_timeout_lo >> 19);
> -
> -	/* Convert to jiffies */
> -	csr->expire = (unsigned long)(units * HZ) >> 13UL;
> -
> -	/* Just to keep from rounding low */
> -	csr->expire++;
> -
> -	HPSB_VERBOSE("CSR: setting expire to %lu, HZ=%u", csr->expire, HZ);
> +	HPSB_VERBOSE("CSR: setting expire to %lu, (%lu msecs)", csr->expire, msecs);
>  }
>  
>  

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/



