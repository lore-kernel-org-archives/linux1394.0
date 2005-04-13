From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [Freebob-devel] firmware version
Message-ID: <20050413230540.GF1111@conscoop.ottawa.on.ca>
References: <20050405173848.GU1111@conscoop.ottawa.on.ca> <4252FB57.90909@joow.be> <20050413201704.GC1111@conscoop.ottawa.on.ca> <425D975A.8050503@dennedy.org>
Mime-Version: 1.0
In-Reply-To: <425D975A.8050503@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 13 16:07:08 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Pieter Palmers <pieterp@joow.be>, freebob-devel@lists.sourceforge.net, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, Apr 13, 2005 at 06:04:10PM -0400, Dan Dennedy wrote:
> Jody McIntyre wrote:
> >allocation fix.  Multichannel ISO receive still sucks; it should be 
> >possible
> >to use both legacy and non-legacy modes at the same time, but with this
> 
> The point of deprecation is to eliminate worries such as this. The 
> legacy raw1394 iso API has been marked deprecated for the past two 
> libraw1394 releases.

If you're serious about removing it, you should probably add warnings to
the headers so that people building programs using the legacy calls know
they're deprecated.  Then we should add printk() messages when legacy
modes are used, advising users that they will disappear in a future
kernel version.  Finally, we can remove them from the kernel.  Does this
sound OK?  IMO we should fix the legacy modes or get rid of them...

Jody



