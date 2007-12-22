Message-ID: <476CDA2A.8050106@s5r6.in-berlin.de>
Date: Sat, 22 Dec 2007 10:34:34 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Fix extraction of source node id
References: <20071221173215.GA17495@ubuntu>
In-Reply-To: <20071221173215.GA17495@ubuntu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Rabin Vincent <rabin@rab.in>
Cc: linux1394-devel@lists.sourceforge.net

Rabin Vincent wrote:
> Fix extraction of the source node id from the packet header.
...
> @@ -650,7 +650,7 @@ fw_core_handle_request(struct fw_card *card, struct fw_packet *p)
>  		 HEADER_GET_OFFSET_HIGH(p->header[1]) << 32) | p->header[2];
>  	tcode       = HEADER_GET_TCODE(p->header[0]);
>  	destination = HEADER_GET_DESTINATION(p->header[0]);
> -	source      = HEADER_GET_SOURCE(p->header[0]);
> +	source      = HEADER_GET_SOURCE(p->header[1]);

Thanks, I will commit this to linux1394-2.6.git later today.  I wondered
why this bug didn't create lots of easily noticeable trouble yet,
particular when fw-sbp2 receives status write requests.  Well, fw-sbp2
never looks at the source_ID, unlike the sbp2 driver.  Food for thought.
-- 
Stefan Richter
-=====-=-=== ==-- =-==-
http://arcgraph.de/sr/



