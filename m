Message-ID: <48877DE5.3090402@s5r6.in-berlin.de>
Date: Wed, 23 Jul 2008 20:52:21 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: Include iso timestamp in headers
	when	header_size > 4
References: <1216794220.18969.14.camel@pisces.mit.edu>
In-Reply-To: <1216794220.18969.14.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> header_size = 8 now passes the header quadlet followed by the timestamp
> quadlet.  When header_size > 8, quadlets are stripped from the payload.
> The header_size = 4 case remains identical.

Looks good to me.  Thanks.

...
> I have tested this patch with both the packet-per-buffer and dual-buffer
> cases.  The patch to bump the API version will be separate, because
> there are a number of concurrent changes that I will be submitting and I
> want them all to fall under the same version bump.

So you are going to send a documentation update for 
<linux/firewire-cdev.h> too, I presume.

(I haven't committed it yet, in case anybody has a concern...)
-- 
Stefan Richter
-=====-==--- -=== =-===
http://arcgraph.de/sr/



