From: Erik Andersen <andersen@codepoet.org>
Subject: Re: Branch stable for linux-2.4
Message-ID: <20021021004217.GA5797@codepoet.org>
Reply-To: andersen@codepoet.org
References: <20021020152418.GC696@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20021020152418.GC696@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 20 17:43:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Sun Oct 20, 2002 at 11:24:18AM -0400, Ben Collins wrote:
> I'd like to branch a stable tree for linux-2.4. This tree would no
> longer get any feature changes, but only fixes for any known problems
> (probably mostly backported from the trunk).
> 
> I'd then like to start implementing work queues and driverfs in the head
> branch (linux-2.5/2.6 work), aswell as a total rewrite of the packet
> handling (I'll send a proposal on this later).
> 
> Any objections, comments, different ideas?

Seems fine.  BTW, in speaking with the SCSI stack folk regarding
hotplugging, the powers that be feel it would be better if nodemgr
would provice userspace with the host/controller/id/lun so that
user-space would be the one to echo "scsi add-single-device" and
such into /proc/scsi/scsi.  To do that, 1394 drivers would need
to register some kindof low-level 1394 driver specific nodemgr 
hotplug callback, since nodemgr knows nothing special about SBP2
and host/controller/id/luns...

I have made some updates to my 1394 hotplug patch (fixed
coldplugging), but I've not yet implemented this change.  If the
above hotplug scheme seems workable, let me know and I'd be
happy to implement it.

 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



