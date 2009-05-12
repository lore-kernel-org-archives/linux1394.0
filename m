Date: Tue, 12 May 2009 09:43:51 -0700
From: Greg KH <greg@kroah.com>
Subject: Re: [PATCH] firewire: remove driver_data direct access of struct
	device
Message-ID: <20090512164351.GI16247@kroah.com>
References: <4A088827.7000907@gmail.com> <4A08B9AD.3030208@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <4A08B9AD.3030208@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: krh@redhat.com, linux1394-devel@lists.sourceforge.net, Greg Kroah-Hartman <gregkh@suse.de>, Roel Kluin <roel.kluin@gmail.com>, lkml <linux-kernel@vger.kernel.org>

On Tue, May 12, 2009 at 01:50:05AM +0200, Stefan Richter wrote:
> Roel Kluin wrote:
> > To avoid direct access to the driver_data pointer in struct device, the
> > functions dev_get_drvdata() and dev_set_drvdata() should be used.
> > 
> > Signed-off-by: Roel Kluin <roel.kluin@gmail.com>
> 
> Greg has this already in his driver core tree.
> 
> BTW Greg, just in case, the patches
> "firewire: remove driver_data direct access of struct device" and
> "ieee1394: remove driver_data direct access of struct device"
> which you posted on April 30 are
> Acked-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Thanks, I've added your acks to the patches.

greg k-h



