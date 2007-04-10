Date: Mon, 9 Apr 2007 17:25:29 -0700
From: Greg KH <gregkh@suse.de>
Subject: Re: patch ieee1394-rwsem-removal.patch added to gregkh-2.6 tree
Message-ID: <20070410002529.GA29275@suse.de>
References: <20070409230425.22546D27A75@imap.suse.de>
	<461AD7DB.9030407@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <461AD7DB.9030407@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: greg@kroah.com, linux1394-devel@lists.sourceforge.net, bcollins@debian.org

On Tue, Apr 10, 2007 at 02:18:35AM +0200, Stefan Richter wrote:
> gregkh@suse.de wrote:
> > The subsystem rwsem is not used by the driver core at all, so the use of
> > it in the ieee1394 code doesn't make any sense.  They might possibly
> > want to use a local lock, but as most of these operations are already
> > protected by a local lock, it really doesn't look like it would be
> > needed.
> 
> This will clash with "ieee1394: deserialize nodemgr between several
> hosts", currently in -mm.
> http://git.kernel.org/?p=linux/kernel/git/ieee1394/linux1394-2.6.git;a=commitdiff;h=d7b358d78721c9759fda399e36f5b8fd076ad28d

How will it clash?  I don't see any thing that would conflict, what am I
missing?

Are you trying to depend on that subsystem rwsem?

> I will revert that.

Why?

> (When) do you plan to send ieee1394-rwsem-removal.patch upstream?

Once 2.6.21 is out.  I want to just drop that semaphore as people are
using it incorrectly (i.e. it shouldn't be used at all).

> Or would you prefer me to prepare something for the next merge window
> which replaces both of these patches?

Sure, that's fine with me, whatever is easier for you to do.

thanks,

greg k-h



