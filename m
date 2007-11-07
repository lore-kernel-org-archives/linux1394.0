Message-ID: <47324599.3050307@s5r6.in-berlin.de>
Date: Thu, 08 Nov 2007 00:09:13 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] try2: quiet logout errors on device removal
References: <20071106210818.GB30452@redhat.com>
	<4730E685.4010208@s5r6.in-berlin.de>
	<4732361C.4040501@s5r6.in-berlin.de>
	<20071107223900.GA14938@redhat.com>
In-Reply-To: <20071107223900.GA14938@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> Ok, here's an updated patch.  This one suppresses both reply timed out
> and management write failed errors on LOGOUT requests.

Thanks.  Committed to linux1394-2.6.git, with...

> +		 * logout requests frequently get sent to devices that aren't
> +		 * there any more, resulting in extraneous error messages in
> +		 * the logs.  Unfortunately, this means logout requests that
> +		 * acutally fail don't get logged.
                     ^^
...these two bytes swapped. :-)

> +		 * On device removal from the bus, sometimes the logout
> +		 * request times out, sometimes it just fails.

I will try to find out someday what circumstances lead to one or the other.
-- 
Stefan Richter
-=====-=-=== =-== -=---
http://arcgraph.de/sr/



