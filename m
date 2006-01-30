From: Greg KH <gregkh@suse.de>
Subject: Re: [PATCH] ieee1394: remove devfs support
Message-ID: <20060131060310.GA11900@suse.de>
References: <tkrat.3e0c8ea0d923f632@s5r6.in-berlin.de> <20060131051947.GZ9667@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20060131051947.GZ9667@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan 30 22:04:03 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Tue, Jan 31, 2006 at 12:19:47AM -0500, Jody McIntyre wrote:
> On Sun, Jan 29, 2006 at 06:21:26PM +0100, Stefan Richter wrote:
> > ieee1394: remove devfs support
> 
> Not sure about this.  I agree with the principle, but this patch
> actually creates _more_ work for Greg since he now has to update that
> massive "remove devfs" patch he's been carrying all these months :)

Handing merges like this are a piece of cake, I was already starting to
split things up on the devfs series into different subsystems, to try to
go about it in a different way.

> I'll apply if I see an ack from Greg.

Acked-by: Greg Kroah-Hartman <gregkh@suse.de>

thanks,

greg k-h



