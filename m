Subject: Re: ieee1394 patch
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030320194902.GI7045@phunnypharm.org>
References: <1048187043.16984.48.camel@localhost>
	 <20030320194902.GI7045@phunnypharm.org>
Message-Id: <1048190569.16984.79.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 20 12:06:05 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux-hotplug-devel@lists.sourceforge.net, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-03-20 at 14:49, Ben Collins wrote:
> > 
> > #!/bin/bash
> > if [ "${ACTION}" = "add" ]; then
> > 	. rescan-scsi-bus.sh
> > else
> > 	. rescan-scsi-bus.sh -r
> > fi
> 
> Make sure this doesn't run on 2.5.x. We have scsi hotplug there.

Good point. This is mostly an example of my personal configuration. It
should be easy to add sed against uname or /proc/version to check the
kernel version for a generic script.





