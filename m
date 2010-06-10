Message-ID: <4C11526E.6030600@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 23:00:30 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 16/16] firewire: core: always enable cycle master packets
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-17-git-send-email-clemens@ladisch.de>
In-Reply-To: <1276157325-12606-17-git-send-email-clemens@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> As part of the bus manager responsibilities, make sure that the cycle
> master sends cycle start packets.  This is needed when the old bus
> manager disabled the cycle master's cmstr bit and there are iso-capable
> nodes on the new bus.

Looks OK.

[...]
> +		rcode = fw_run_transaction(card, TCODE_WRITE_QUADLET_REQUEST,
> +				root_id, generation, SCODE_100,
> +				CSR_REGISTER_BASE + CSR_STATE_SET,
> +				card->bm_transaction_data, sizeof(u32));

Note to self:  Change core-card.c and sbp2.c to have an 8 or 4 as size
argument of fw_run_transaction and fw_send_request instead of the silly
sizeof()s.
-- 
Stefan Richter
-=====-==-=- -==- -=-=-
http://arcgraph.de/sr/



