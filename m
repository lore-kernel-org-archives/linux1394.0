Date: Sun, 18 Mar 2012 22:49:22 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 7/7] firewire: allow explicit flushing of iso packet
	completions
Message-ID: <20120318224922.33d93f74@stein>
In-Reply-To: <4F66242F.8090504@ladisch.de>
References: <4F5E607B.1010109@ladisch.de> <20120317112224.68de1303@stein>
	<4F6622CC.4080704@ladisch.de> <4F66242F.8090504@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 18 Clemens Ladisch wrote:
> --- a/drivers/firewire/core-iso.c
> +++ b/drivers/firewire/core-iso.c
> @@ -192,6 +192,12 @@ void fw_iso_context_queue_flush(struct fw_iso_context *ctx)
>  }
>  EXPORT_SYMBOL(fw_iso_context_queue_flush);
> 
> +int fw_iso_context_flush_completions(struct fw_iso_context *ctx)
> +{
> +	return ctx->card->driver->flush_iso_completions(ctx);
> +}
> +EXPORT_SYMBOL(fw_iso_context_flush_completions);
> +

I looked through patches 1/7...7/7, smoke-tested them with coriander/
firedtv/ jackd/ kino/ snd-dice, replaced "3.?" by "3.4" in patch 6/7 and
7/7, committed the series to the branch "iso-flush" at linux1394.git, and
pulled this branch into the for-next branch.  If nobody on linux1394-devel
complains, I will include "iso-flush" in the post-3.3 pull request to
Linus in about a week.

Folks might ask though what the unused EXPORT_SYMBOL is about.  Do you
expect a user of this symbol to show up on one or another development
repo in a not so distant future?
-- 
Stefan Richter
-=====-===-- --== =--=-
http://arcgraph.de/sr/



