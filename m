From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2: initial bus scan gone
Message-ID: <20030429142707.GL20083@phunnypharm.org>
References: <20030428155650.07dd6d69.billfink@mindspring.com> <200304282130.h3SLUURo002025@hirsch.in-berlin.de> <20030429102848.GA5224@codepoet.org>
Mime-Version: 1.0
In-Reply-To: <20030429102848.GA5224@codepoet.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 29 07:49:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Erik Andersen <andersen@codepoet.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Tue, Apr 29, 2003 at 04:28:48AM -0600, Erik Andersen wrote:
> On Mon Apr 28, 2003 at 11:31:01PM +0200, Stefan Richter wrote:
> > On 28 Apr, Bill Fink wrote:
> > > On Sun, 27 Apr 2003, Ben Collins wrote:
> > >> load sbp2
> > >> 	register with ieee1394 layer highlevel/protocol
> > >> 		ieee1394 layer calls add_host callbacks, registering a
> > >> 		template/host for each one
> > >> 			scsi detect callback
> > >> 			scsi scan
> > >> 		ieee1394 layer calls ud probe callbacks, registering
> > >> 		scsi devices
> > > So you seem to be saying the scsi scan is still being done.  The message
> > > I responded to indicated that it was not, which is what concerned me.
> > 
> > If I understand it correctly, the SCSI subsystem still runs the
> > bus scan, but the sbp2 host adapter has just an empty bus
> > attached to it at this moment. Devices are added to the bus later
> > by initiative of the ieee1394 mid level, after which an enforced
> > SCSI bus scan is due.
> 
> At least for me, with the latest and greatest, sbp2 devices never
> show up as part of the SCSI subsystem (i.e. get entries within
> /proc/scsi/scsi) without manual intervention.
> 
> The fix for this problem in 2.4.x remains as simple as always.
> Make the SCSI subsystem export scsi_add_single_device() and
> scsi_remove_single_device() and adapt sbp2.c to make use of these
> interfaces.  Be aware, the last time I posted this, the kernel
> gods declared this will not going into the mainline kernel.
> Regardless, for those that want to avoid messing with nasty scsi
> bus scanning shell scripts, this is a pretty good way to go,
> 
> The attached patch, updated per the latest and greatest in the
> linux-2.4 branch of subversion, allows sbp2 devices to be
> automagically added to and removed from the SCSI subsystem. 
> I've been using this for months without any problems,

As usual, if you can convince the scsi maintainers to accept the patch,
I will change sbp2 to use it.


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



