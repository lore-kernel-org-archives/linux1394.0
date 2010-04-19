Date: Mon, 19 Apr 2010 20:09:48 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: core: make transaction label allocation more
	robust
In-Reply-To: <4BCC76CA.3070007@ladisch.de>
Message-ID: <tkrat.1fd4f5c3002ae8b8@s5r6.in-berlin.de>
References: <4BCC76CA.3070007@ladisch.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On 19 Apr, Clemens Ladisch wrote:
> If one request is so long-lived that it does not get a response before
> the following 63 requests, its bit in tlabel_mask is still set when the
> next request tries to allocate a transaction label for that number.  In
> this state, while the first request is not completed or timed out, no
> new requests can be submitted.
> 
> To fix this, skip over any label still in use, and do not error out
> unless we have entirely run out of labels.

I guessed that nobody is going to object and committed it to
linux1394-2.6.git#master.  Thanks,
-- 
Stefan Richter
-=====-==-=- -=-- =--==
http://arcgraph.de/sr/




