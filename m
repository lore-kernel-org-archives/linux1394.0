From: Manish Singh <manish.singh@oracle.com>
Subject: Re: Oracle SBP2 endpoint code
Message-ID: <20031022214439.GA1569@ca-server1.us.oracle.com>
Reply-To: Manish Singh <manish.singh@oracle.com>
References: <87he24eldg.fsf@enki.rimspace.net> <20031020024836.GI866@phunnypharm.org> <878yngehih.fsf@enki.rimspace.net> <20031020074805.GA28658@aldebaran.wimmekes.net> <20031020230245.GB16911@ca-server1.us.oracle.com> <87k76xk5af.fsf@enki.rimspace.net> <20031022150121.GZ518@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20031022150121.GZ518@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 22 15:51:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Daniel Pittman <daniel@rimspace.net>, linux1394-devel@lists.sourceforge.net

On Wed, Oct 22, 2003 at 11:01:21AM -0400, Ben Collins wrote:
> On Wed, Oct 22, 2003 at 07:09:12PM +1000, Daniel Pittman wrote:
> > On Mon, 20 Oct 2003, Manish Singh wrote:
> > 
> > [... access to the endpoint sources ...]
> > 
> > > I also just put up a tarball of the current sources, so that might be
> > > easier to build.
> > 
> > Well, I have had a chance to build the 'endpoint' code and give it a try
> > on my system now. It seems to work pretty well, with three issues I
> > found in my quick tests and code reading:
> > 
> > 1. SBP-2 disks vanishing stay in /proc/scsi/scsi
> > 
> > When I killed the endpoint code, or unplugged the remote node, I still
> > had the SBP-2 disk registered as a SCSI device.
> > 
> > This is fine when, for example, a bus reset is in progress, but not
> > ideal if I have unplugged the device.
> > 
> > Is there some interface I am missing (Linus kernel 2.6.0-test6) to let
> > me tell the SBP-2 subsystem that the disk is gone forever?
> 
> A bus reset needs to occur in order for the bus to be rescanned.
> Removing an endpoint should cause a bus reset.

I've thought about forcing a bus reset on program exit, as well as in a
signal handler, but I haven't coded it up yet.

> > 2. endpoint does not support large files/devices.
> > 
> > The key application I have in mind for the endpoint code is to replace
> > NFS in exporting large RAID arrays to my central server from the nodes
> > they run on, and hopefully improving performance and/or reliability in
> > the process.
> > 
> > It looks to me like there is a reasonable degree of work in getting
> > endpoint up to speed for files larger than 2, or possibly 4, GB in size.
> 
> If the code is written correctly, you should be able to add
> -D_LARGEFILE_SOURCE and -D_FILE_OFFSET_BITS=64 to your CFLAGS when
> building the endpoint code.

Mods for that is in svn, based on a patch Daniel provided.

-Manish



