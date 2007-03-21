Message-ID: <46015B69.3010208@s5r6.in-berlin.de>
Date: Wed, 21 Mar 2007 17:20:57 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/3] Make use of struct device_type.
References: <11744387151719-git-send-email-krh@redhat.com>	
	<4600FBC4.3060404@s5r6.in-berlin.de>	
	<59ad55d30703210739s3c283eb4ob0159d20d1291312@mail.gmail.com>	
	<46014D9D.8060107@s5r6.in-berlin.de>
	<59ad55d30703210848g2ef59812t7722647b2a5eb81c@mail.gmail.com>
In-Reply-To: <59ad55d30703210848g2ef59812t7722647b2a5eb81c@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> Something like this then, except the "read the
> block" loop is already cryptic enough as it is...

Maybe this is a good opportunity to let someone else* have a good look
at the loop, interpret it, propose a more obvious format, then add this
0x1b thing.

*) E.g. me who looked at the patches as they came in but admittedly
rarely on the resulting bigger picture.
-- 
Stefan Richter
-=====-=-=== --== =-=-=
http://arcgraph.de/sr/



