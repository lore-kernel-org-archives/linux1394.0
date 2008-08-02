Message-ID: <4894AA36.1090505@s5r6.in-berlin.de>
Date: Sat, 02 Aug 2008 20:40:54 +0200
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

David Moore wrote on 2008-07-23:
> Previously, when an iso context had header_size > 4, the iso header
> (len/tag/channel/tcode/sy) was passed to userspace followed by quadlets
> stripped from the payload.  This patch changes the behavior:
> header_size = 8 now passes the header quadlet followed by the timestamp
> quadlet.  When header_size > 8, quadlets are stripped from the payload.
> The header_size = 4 case remains identical.
> 
> Since this alters the semantics of the API, the firewire API version
> needs to be bumped concurrently with this change.
> 
> This change also refactors the header copying code slightly to be much
> easier to read.
> 
> Signed-off-by: David Moore <dcm@acm.org>
> ---
>  drivers/firewire/fw-ohci.c |   72 ++++++++++++++++++++-----------------------
>  1 files changed, 34 insertions(+), 38 deletions(-)

Committed to linux1394-2.6.git.  It's currently visible in a topic 
branch called cdev and in the catch-all branch master.  I will expose it 
to the for-next branch when the documentation update and API version 
increment arrive.

Thanks,
-- 
Stefan Richter
-=====-==--- =--- ---=-
http://arcgraph.de/sr/



