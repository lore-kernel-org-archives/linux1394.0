Message-ID: <4C0BD3A5.5060905@s5r6.in-berlin.de>
Date: Sun, 06 Jun 2010 18:58:13 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH libraw1394 0/7] misc libraw1394 fixlets
References: <tkrat.d11bf14137977e95@s5r6.in-berlin.de>	<tkrat.0a1f68f373e3e503@s5r6.in-berlin.de>	<20100605202901.24218.qmail@stuge.se>	<201006061109.34853.arnold@arnoldarts.de>	<20100606091343.24876.qmail@stuge.se>	<4C0BA955.8050006@s5r6.in-berlin.de>
	<20100606161530.28730.qmail@stuge.se>
In-Reply-To: <20100606161530.28730.qmail@stuge.se>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Peter Stuge wrote:
> You could sprinkle some options on top, but I doubt it'll help if
> the problem is timing related:
> 
> valgrind --trace-children=yes --run-libc-freeres=yes \
>   --track-origins=yes --free-fill=0xdead \
>   /usr/bin/jackd -P66 -dfirewire -r48000 -p256 -n3

Thanks.  I tried the options together and separately; at least
--track-origins=yes is enough to cause jackd's watchdog to go suicidal
because CPU bandwidth is not enough.  Still couldn't reproduce the
double free.
-- 
Stefan Richter
-=====-==-=- -==- --==-
http://arcgraph.de/sr/



