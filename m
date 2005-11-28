From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] ieee1394: resume remote ports when starting a host
Message-ID: <20051128192328.GI20781@conscoop.ottawa.on.ca>
References: <200511261510.jAQF9mXm010123@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200511261510.jAQF9mXm010123@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 28 11:25:06 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Will Dormann <wdormann@yahoo.com>

On Sat, Nov 26, 2005 at 04:09:33PM +0100, Stefan Richter wrote:
> [...]

> +	 * XXX What about a suspended device behind a suspended device? */
> +	if (!host->resume_packet_broadcast) {
> +		int err = 1;
> +		struct hpsb_packet *packet = hpsb_make_phypacket(host,
> +			0x003c0000 | NODEID_TO_NODE(host->node_id) << 24);

Can you #define that value this in a header (ieee1394.h maybe?)

Other than that, this looks OK.  

Cheers,
Jody

> +
> +		if (packet) {
> +			packet->generation = get_hpsb_generation(host);
> +			err = hpsb_send_packet(packet);
> +		}
> +		if (err)
> +			HPSB_ERR("fw-host%d: Failed to broadcast resume packet",
> +				 host->id);
> +		else {
> +			host->resume_packet_broadcast = 1;
> +			HPSB_INFO("fw-host%d: Broadcast resume packet",
> +				  host->id);
> +		}
> +	}
> +
>  	/* If there is no bus manager then we should set the root node's
>  	 * force_root bit to promote bus stability per the 1394
>  	 * spec. (8.4.2.6) */
> 
> 
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: Splunk Inc. Do you grep through log files
> for problems?  Stop!  Download the new AJAX search engine that makes
> searching your log files as easy as surfing the  web.  DOWNLOAD SPLUNK!
> http://ads.osdn.com/?ad_id=7637&alloc_id=16865&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



