From: Ben Collins <bcollins@debian.org>
Subject: Re: ieee1394 patch
Message-ID: <20030320194902.GI7045@phunnypharm.org>
References: <1048187043.16984.48.camel@localhost>
Mime-Version: 1.0
In-Reply-To: <1048187043.16984.48.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 20 11:51:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux-hotplug-devel@lists.sourceforge.net, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, Mar 20, 2003 at 02:04:04PM -0500, Dan Dennedy wrote:
> I am a member of the Linux 1394 team, and I have been improving hotplug
> capabilities of various ieee1394 modules. Below is my patch to the agent
> script. For two different classes of video camera, some applications
> require 2 modules: one for the control protocol and another for the
> streaming video. Therefore, you see I removed that break. Also, I added
> support for a module-specific script directory. This is especially
> useful for sbp2 to invoke the popular rescan-scsi-bus.sh script, 
> /etc/hotplug/ieee1394/sbp2 script:
> 
> #!/bin/bash
> if [ "${ACTION}" = "add" ]; then
> 	. rescan-scsi-bus.sh
> else
> 	. rescan-scsi-bus.sh -r
> fi

Make sure this doesn't run on 2.5.x. We have scsi hotplug there.



-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



