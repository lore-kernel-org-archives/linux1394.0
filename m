Date: Wed, 30 May 2007 23:13:57 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: combine bitfield in userspace ABI
In-Reply-To: <tkrat.06ec8e9c68a20db6@s5r6.in-berlin.de>
Message-ID: <tkrat.5bac5b55c97e472e@s5r6.in-berlin.de>
References: <tkrat.357cade7c52747f0@s5r6.in-berlin.de>
	<20070530201830.GE4641@redhat.com>
	<tkrat.06ec8e9c68a20db6@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: Kristian H?gsberg <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

I wrote:
> +	__u8 interrupt;		/* 1 bit.  Generate interrupt on this packet. */
> +	__u8 skip;		/* 1 bit.  Set to not send packet at all. */
> +	__u8 tag;		/* 2 bits. */
> +	__u8 sy;		/* 4 bits. */
> +	__u8 header_length;	/* Length of immediate header. */

Maybe better:

	__u8 interrupt;		/* Generate interrupt on this packet.  0 or 1 */
	__u8 skip;		/* Set to not send packet at all.      0 or 1 */
	__u8 tag;		/* 0...3 */
	__u8 sy;		/* 0...15 */
	__u8 header_length;	/* Length of immediate header. */

Is there more to say about sy and tag?
-- 
Stefan Richter
-=====-=-=== -=-= ====-
http://arcgraph.de/sr/




