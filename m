Date: Tue, 6 Feb 2007 01:48:25 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: ohci1394 broke 2.6.19 -> 2.6.20-rc1
In-Reply-To: <tkrat.f2510ec744e6b5c8@s5r6.in-berlin.de>
Message-ID: <tkrat.064c609db01a3918@s5r6.in-berlin.de>
References: <e6babb600702051521l4a08eb2dw2a7f423fd0d7edd7@mail.gmail.com>
	<tkrat.c39467d7194502c4@s5r6.in-berlin.de>
	<tkrat.f2510ec744e6b5c8@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Robert Crocombe <rcrocomb@gmail.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>, linux-kernel <linux-kernel@vger.kernel.org>

I wrote:
> @@ -1132,6 +1132,7 @@ static int __init ieee1394_init(void)
>  		}
>  	}
>  
> +	ret = driver_register(&nodemgr_mid_layer_driver);
>  	ret = class_register(&hpsb_host_class);
>  	if (ret < 0)
>  		goto release_all_bus;

I think I make that a
	WARN_ON(driver_register(&nodemgr_mid_layer_driver));
-- 
Stefan Richter
-=====-=-=== --=- --==-
http://arcgraph.de/sr/





