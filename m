Subject: Re: sbp2: initial bus scan gone
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
In-Reply-To: <20030430062947.GA14104@codepoet.org>
References: <20030429172820.GA8893@codepoet.org>
	 <200304292207.h3TM7juh003276@hirsch.in-berlin.de>
	 <20030429233944.36c1b7ff.billfink@mindspring.com>
	 <20030430062947.GA14104@codepoet.org>
Message-Id: <1051692576.579.55.camel@gaston>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 30 01:53:14 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: andersen@codepoet.org
Cc: linux1394-devel@lists.sourceforge.net, oliver@neukum.name

Hi !

I have no time to dive into the flamewar, though what I think about
all this is:

1) for 2.4, export the functions and get it working, period. hotplug
isn't ready in 2.4 anyway.

2) for 2.5, the problem everybody seem to overlook is that we are
actually facing 2 levels of hotplug and we should work this as such:

 - ieee1394 calls hotplug for sbp2, that has nothing to do
 with disks, scsi, whatever, it just loads the sbp2 module
 if it's here

 - sbp2 calls hotplug to advertise devices. That could cause the
 load of scsi hd driver, cd driver, tape driver or whatever. That
 way, sbp2 can provide all of the necessary missing informations
 to hotplug scripts and it doesn't even need to be sbp2-specific
 but could probably be a scsi-hotplug-generic hotplug call that
 would then be shareable with USB storage

sbp2 should really be considered as a bridge device here. There
is a distinction on hotplug'ing the bridge itself, and descovery
of devices on the SCSI bus provided by that bridge

Ben



