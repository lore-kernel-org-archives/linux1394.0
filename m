Message-ID: <48CB7A60.3080506@s5r6.in-berlin.de>
Date: Sat, 13 Sep 2008 10:31:28 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
References: <1219726887.9741.32.camel@pisces.mit.edu>
In-Reply-To: <1219726887.9741.32.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> @@ -2424,13 +2495,33 @@ ohci_dequeue_iso(struct fw_iso_context *base, struct fw_iso_buffer *buffer,
>  	desc = list_first_entry(&ctx->context.buffer_list,
>  			struct descriptor_buffer, list);
>  	last = ctx->context.last_dequeued;
> +
> +	if (base->type == FW_ISO_CONTEXT_RECEIVE &&
> +			!ctx->context.ohci->use_dualbuffer) {
> +		/*
> +		 * Initialize the head marker when consolidating
> +		 * packet-per-buffer buffers to emulate dual-buffer.  The
> +		 * last descriptor is modified so that next_descriptor_marker
> +		 * does the right thing.
> +		 */
> +		last->transfer_status = 1;

Sparse points out that this needs to be
		last->transfer_status = cpu_to_le16(1);
right?

I now tested this patch with dvgrab 3.1 + libiec61883 v1.1.0 + 
libraw1394 v2.0.0 + miniDV camcorder + OHCI 1.0 Agere FW323 on x86-64 as 
well.  Alas dvgrab immediately fails with segmentation fault.  The 
kernel log contains:
dvgrab[12720] general protection ip:7f69469f0af7 sp:41c14e90 error:0 in 
libiec61883.so.0.1.0[7f69469e9000+c000]

Coriander continues to work with the same controller and Unibrain Fire-i.
-- 
Stefan Richter
-=====-==--- =--= -==-=
http://arcgraph.de/sr/



