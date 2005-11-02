From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH 4/7] ieee1394: partial whitespace cleanup
Message-ID: <20051102204658.GP3214@conscoop.ottawa.on.ca>
References: <43668952.6010708@s5r6.in-berlin.de> <200510312123.j9VLN2WZ001409@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200510312123.j9VLN2WZ001409@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov  2 12:49:41 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org, dan@dennedy.org

On Mon, Oct 31, 2005 at 10:21:37PM +0100, Stefan Richter wrote:
> [...]

> -	.name =		SBP2_DEVICE_NAME,
> -	.host_reset =	sbp2_host_reset,
> +	.name = SBP2_DEVICE_NAME,
> +	.host_reset = sbp2_host_reset,
>  };

I like the original version better.  Lindent doesn't always do the right
thing.

Everything else looks good though, thanks :)

Cheers,
Jody



