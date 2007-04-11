Message-ID: <461D72BF.8000805@s5r6.in-berlin.de>
Date: Thu, 12 Apr 2007 01:43:59 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/5] Byteswap iso header so all headers are presented
	as be32.
References: <1176243080579-git-send-email-krh@redhat.com>	
	<461D6132.8030000@s5r6.in-berlin.de>
	<59ad55d30704111544g1f0f98adxdfc70be0c7b564f7@mail.gmail.com>
	<461D7223.2040409@s5r6.in-berlin.de>
In-Reply-To: <461D7223.2040409@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

I wrote:
> One more question:  sbp2_agent_reset's fw_send_request returns before
> the write transaction was completed, doesn't it?  (IMO it would be
> better if it slept until the transaction was completed or timed out.)
            ^^
"it" = sbp2_agent_reset, if called by the SCSI error handler.
-- 
Stefan Richter
-=====-=-=== -=-- -==--
http://arcgraph.de/sr/



