Message-ID: <466C5198.8040207@s5r6.in-berlin.de>
Date: Sun, 10 Jun 2007 21:31:36 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: support S100B...S400B and link slower than PHY
References: <466BE813.6040207@s5r6.in-berlin.de>	
	<tkrat.e9356d82428ee40f@s5r6.in-berlin.de>
	<59ad55d30706101206u57bc414dx466252a2d732c244@mail.gmail.com>
In-Reply-To: <59ad55d30706101206u57bc414dx466252a2d732c244@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

PS:

+		if (device->max_speed == SCODE_BETA &&
+		    device->card->link_speed > SCODE_800)
+			device->max_speed = SCODE_3200;

can be optimized to

+		/* for S1600 and S3200 */
+		if (device->max_speed == SCODE_BETA)
+			device->max_speed = device->card->link_speed;

Of course it's just fluff as long as 1394b implementations don't exceed
S800.
-- 
Stefan Richter
-=====-=-=== -==- -=-=-
http://arcgraph.de/sr/



