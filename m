Message-ID: <1357657153.3420.3.camel@thor.lan>
Subject: Re: [PATCH v2 0/5] staging/fwserial: Address reviewer comments
From: Peter Hurley <peter@hurleysoftware.com>
Date: Tue, 08 Jan 2013 09:59:13 -0500
In-Reply-To: <20130107232206.GA15244@kroah.com>
References: <1355551400-8204-1-git-send-email-peter@hurleysoftware.com>
	<20130107232206.GA15244@kroah.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Mon, 2013-01-07 at 15:22 -0800, Greg Kroah-Hartman wrote:
> On Sat, Dec 15, 2012 at 01:03:14AM -0500, Peter Hurley wrote:
> > Overdue respin.
> > v2 changes:
> >    Don't use 'card' when referring to firewire node
> >    Removed lower clamp in link_speed_to_max_payload()
> >    Ripped out the bandwidth limit logic
> >    Drop suggestion to integrate link_speed_to_max_payload()
> >      & device_max_receive()
> >    Note required minimum max_rec value for OHCI-compliant devices
> 
> Ugh, I applied the first version of this series, many apologies.  Can
> you send me follow-on patches with just the differences here?

I saw that - no worries. I'll send follow-on patches today or tomorrow.

Regards,
Peter Hurley






