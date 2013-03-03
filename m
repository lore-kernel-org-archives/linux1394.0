Date: Sun, 3 Mar 2013 22:26:16 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 14/14] MAINTAINERS: use same pattern for firewire in uapi
Message-ID: <20130303222616.6e902a51@stein>
In-Reply-To: <1362275632-20242-15-git-send-email-cesarb@cesarb.net>
References: <1362275632-20242-1-git-send-email-cesarb@cesarb.net>
	<1362275632-20242-15-git-send-email-cesarb@cesarb.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Cesar Eduardo Barros <cesarb@cesarb.net>
Cc: Joe Perches <joe@perches.com>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Mar 02 Cesar Eduardo Barros wrote:
> This avoids a false positive in the checkmaintainers.py script.
[...]
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -3236,7 +3236,7 @@ W:	http://ieee1394.wiki.kernel.org/
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git
>  S:	Maintained
>  F:	drivers/firewire/
> -F:	include/linux/firewire.h
> +F:	include/linux/firewire*.h
>  F:	include/uapi/linux/firewire*.h
>  F:	tools/firewire/
>  

I prefer "include/linux/firewire.h".
-- 
Stefan Richter
-=====-===-= --== ---==
http://arcgraph.de/sr/



