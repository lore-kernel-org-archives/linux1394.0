From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2: initial bus scan gone
Message-ID: <20030430114340.GC348@phunnypharm.org>
References: <20030429172820.GA8893@codepoet.org> <200304292207.h3TM7juh003276@hirsch.in-berlin.de> <20030429233944.36c1b7ff.billfink@mindspring.com> <20030430062947.GA14104@codepoet.org> <1051692576.579.55.camel@gaston>
Mime-Version: 1.0
In-Reply-To: <1051692576.579.55.camel@gaston>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 30 05:07:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Benjamin Herrenschmidt <benh@kernel.crashing.org>
Cc: andersen@codepoet.org, linux1394-devel@lists.sourceforge.net, oliver@neukum.name

On Wed, Apr 30, 2003 at 10:49:37AM +0200, Benjamin Herrenschmidt wrote:
> Hi !
> 
> I have no time to dive into the flamewar, though what I think about
> all this is:
> 
> 1) for 2.4, export the functions and get it working, period. hotplug
> isn't ready in 2.4 anyway.
> 
> 2) for 2.5, the problem everybody seem to overlook is that we are
> actually facing 2 levels of hotplug and we should work this as such:
> 
>  - ieee1394 calls hotplug for sbp2, that has nothing to do
>  with disks, scsi, whatever, it just loads the sbp2 module
>  if it's here
> 
>  - sbp2 calls hotplug to advertise devices. That could cause the
>  load of scsi hd driver, cd driver, tape driver or whatever. That
>  way, sbp2 can provide all of the necessary missing informations
>  to hotplug scripts and it doesn't even need to be sbp2-specific
>  but could probably be a scsi-hotplug-generic hotplug call that
>  would then be shareable with USB storage

The SCSI layer should handle this step. We register the device (in 2.5
atleast) with the SCSI layer and it advertises to where ever it needs
to.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



