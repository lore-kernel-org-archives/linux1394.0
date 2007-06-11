Date: Mon, 11 Jun 2007 14:48:22 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [PATCH] firewire: optimize gap count with 1394b leaf nodes
Message-ID: <20070611184822.GA25812@redhat.com>
References: <tkrat.fbf885acd0c22f81@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <tkrat.fbf885acd0c22f81@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: krh@bitplanet.net, linux1394-devel@lists.sourceforge.net

On Sun, Jun 10, 2007 at 05:14:57PM +0200, Stefan Richter wrote:
...
> Index: linux/drivers/firewire/fw-transaction.h
> ===================================================================
> --- linux.orig/drivers/firewire/fw-transaction.h
> +++ linux/drivers/firewire/fw-transaction.h
> @@ -244,8 +244,8 @@ struct fw_card {
>  	struct fw_node *root_node;
>  	struct fw_node *irm_node;
>  	int color;
> -	int gap_count;
> -	int topology_type;
> +	unsigned gap_count : 6;
> +	unsigned beta_repeaters_present : 1;
>  
>  	int index;

Do these need to be bitfields?  For sparsely allocated structures like
fw_card, the code bloat from using bitfield accessor insns probably
exceeds the data memory saved.  I would prefer making them plain
unsigned or int  with comments explaining their usage and legal values.
Something like:

+	/*
+	 * May range from 1(?) to 63
+	 * This is the gap-count for the bus attached to this card.
+	 * All devices on a bus must use the same gap count.  Too small a
+	 * gap count risks collision errors on the bus.  Too large a
+	 * gap count wastes bus bandwidth.  See the standards docs for
+	 * a discussion on gap count optimization.
+	 */
+	unsigned gap_count;
+	/*
+	 * May be zero or nonzero: nonzero means that there are 1394b
+	 * repeaters on the bus, so the gap count cannot be easily(?)
+	 * optimized.
+	 */
+	int beta_repeaters_present;

				-- JF



