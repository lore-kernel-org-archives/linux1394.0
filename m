From: Ben Collins <bcollins@debian.org>
Subject: Re: RFC, patch: ignore "inactive" link
Message-ID: <20021027012116.GE1521@phunnypharm.org>
References: <200210270106.g9R168vZ032157@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200210270106.g9R168vZ032157@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 26 18:22:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

> @@ -1192,8 +1201,14 @@
>  			continue;
>  
>  		if (!sid->link_active) {
> -			nodeid++;
> -			continue;
> +#ifdef CONFIG_IEEE1394_VERBOSEDEBUG
> +			HPSB_DEBUG("link inactive at node " NODE_BUS_FMT ,
> +			           NODE_BUS_ARGS(nodeid));
> +#endif
> +			if (!ignore_inactive_link) {
> +				nodeid++;
> +				continue;
> +			}
>  		}

Just do one if, like:

	if (!sid->link_active && !ignore_inactive_link) {
		nodeid++;
		continue;
	}


Now, this might look ok, but it wont work as-is, I think. I recall that
some of these sorts of nodes required a link-on from the host in order
for them to really be active.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



