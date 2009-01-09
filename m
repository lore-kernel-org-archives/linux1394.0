Date: Fri, 9 Jan 2009 13:54:23 -0800
From: Greg KH <gregkh@suse.de>
Subject: Re: [PATCH post 2.6.28] firewire: core: fix sleep in atomic
	context due to driver core change
Message-ID: <20090109215423.GA7869@suse.de>
References: <496798FE.8030900@s5r6.in-berlin.de>
	<tkrat.34f28fe71f678057@s5r6.in-berlin.de>
	<20090109211718.48a7a4a6@localhost>
MIME-Version: 1.0
In-Reply-To: <20090109211718.48a7a4a6@localhost>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alan Cox <alan@localhost>
Cc: Jay Fenlason <fenlason@redhat.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, Kay Sievers <kay.sievers@vrfy.org>, linux-kernel@vger.kernel.org

On Fri, Jan 09, 2009 at 09:17:18PM +0000, Alan Cox wrote:
> On Fri, 9 Jan 2009 20:49:37 +0100 (CET)
> Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> 
> > Due to commit 2831fe6f9cc4e16c103504ee09a47a084297c0f3, "driver core:
> > create a private portion of struct device", device_initialize() can no
> > longer be called from atomic contexts.
> 
> I don't see why this is neccessary or appropriate - the original commit
> needs to be pulled and the private area allocation rethought.

Ugh, I think you're right.  I'll revert this (and all of the patches in
the series that were needed to get this working properly), and redo the
patch set, first making device_initialize() able to fail, and auditing
all callers to make sure it's not being called in atomic context.

At first glance, I think it's only firewire that is doing this in atomic
context, so Stefan, I wouldn't mind seeing your patch go in as-is just
to make things simpler overall.

I'll go make up the patchset and send them to Linus...

thanks,

greg k-h



