Message-ID: <466DAB7E.6030504@s5r6.in-berlin.de>
Date: Mon, 11 Jun 2007 22:07:26 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: optimize gap count with 1394b leaf nodes
References: <tkrat.fbf885acd0c22f81@s5r6.in-berlin.de>
	<20070611184822.GA25812@redhat.com>
In-Reply-To: <20070611184822.GA25812@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: krh@bitplanet.net, linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> On Sun, Jun 10, 2007 at 05:14:57PM +0200, Stefan Richter wrote:
> ...
>> Index: linux/drivers/firewire/fw-transaction.h
>> ===================================================================
>> --- linux.orig/drivers/firewire/fw-transaction.h
>> +++ linux/drivers/firewire/fw-transaction.h
>> @@ -244,8 +244,8 @@ struct fw_card {
>>  	struct fw_node *root_node;
>>  	struct fw_node *irm_node;
>>  	int color;
>> -	int gap_count;
>> -	int topology_type;
>> +	unsigned gap_count : 6;
>> +	unsigned beta_repeaters_present : 1;
>>  
>>  	int index;
> 
> Do these need to be bitfields?  For sparsely allocated structures like
> fw_card, the code bloat from using bitfield accessor insns probably
> exceeds the data memory saved.  I would prefer making them plain
> unsigned or int 

Well, that's right, one integer member more or less won't make a
difference in a structure like fw_card.  The size of firewire-core.ko
doesn't actually change if I make them plain unsigned or int (on i586),
but I suppose the generated code will be simpler.

> with comments explaining their usage and legal values.
> Something like:
> 
> +	/*
> +	 * May range from 1(?) to 63
> +	 * This is the gap-count for the bus attached to this card.
> +	 * All devices on a bus must use the same gap count.  Too small a
> +	 * gap count risks collision errors on the bus.  Too large a
> +	 * gap count wastes bus bandwidth.  See the standards docs for
> +	 * a discussion on gap count optimization.
> +	 */
> +	unsigned gap_count;
> +	/*
> +	 * May be zero or nonzero: nonzero means that there are 1394b
> +	 * repeaters on the bus, so the gap count cannot be easily(?)
> +	 * optimized.
> +	 */
> +	int beta_repeaters_present;

Some people actually advocate the use of bool for the latter kind of
variable.  Kristian, would you mind if we start using bool in the
firewire codebase?

As for the comments:  Since the two members are not part of an API, I
wouldn't comment themselves but rather the code which uses them, _if_
there is code which is not sufficiently self-explaining.  E.g. in fw-card.c:

-	/* Now figure out what gap count to set. */
+	/*
+	 * Optimize gap count as per 1394a table E-1.  The table doesn't
+	 * cover the typically much larger 1394b repeater delays though.
+	 */
	if (!card->beta_repeaters_present &&
	    card->root_node->max_hops < ARRAY_SIZE(gap_count_table))
		gap_count = gap_count_table[card->root_node->max_hops];
	else
		gap_count = 63;

If the name and type of a variable is chosen well according to its use,
there is no need to comment on meaning and range of values of a variable.

PS:  1394a section E.1 describes a method to determine optimum gap
counts which also works in presence of 1394b repeaters and overlong
cables:  Successively ping all leaf nodes and certain branch nodes,
measure turnaround times, calculate optimum gap count.  I suspect the
gains don't justify the code footprint.
-- 
Stefan Richter
-=====-=-=== -==- -=-==
http://arcgraph.de/sr/



