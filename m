Date: Mon, 7 Jan 2013 15:22:06 -0800
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH v2 0/5] staging/fwserial: Address reviewer comments
Message-ID: <20130107232206.GA15244@kroah.com>
References: <1355551400-8204-1-git-send-email-peter@hurleysoftware.com>
MIME-Version: 1.0
In-Reply-To: <1355551400-8204-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Sat, Dec 15, 2012 at 01:03:14AM -0500, Peter Hurley wrote:
> Overdue respin.
> v2 changes:
>    Don't use 'card' when referring to firewire node
>    Removed lower clamp in link_speed_to_max_payload()
>    Ripped out the bandwidth limit logic
>    Drop suggestion to integrate link_speed_to_max_payload()
>      & device_max_receive()
>    Note required minimum max_rec value for OHCI-compliant devices

Ugh, I applied the first version of this series, many apologies.  Can
you send me follow-on patches with just the differences here?

thanks,

greg k-h



