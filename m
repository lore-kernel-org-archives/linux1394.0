Subject: Re: Oracle SBP2 endpoint code
In-Reply-To: <20031020230245.GB16911@ca-server1.us.oracle.com> (Manish
 Singh's message of "Mon, 20 Oct 2003 16:02:45 -0700")
References: <87he24eldg.fsf@enki.rimspace.net>
	<20031020024836.GI866@phunnypharm.org>
	<878yngehih.fsf@enki.rimspace.net>
	<20031020074805.GA28658@aldebaran.wimmekes.net>
	<20031020230245.GB16911@ca-server1.us.oracle.com>
From: Daniel Pittman <daniel@rimspace.net>
Message-ID: <87k76xk5af.fsf@enki.rimspace.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 22 06:58:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manish Singh <manish.singh@oracle.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, 20 Oct 2003, Manish Singh wrote:

[... access to the endpoint sources ...]

> I also just put up a tarball of the current sources, so that might be
> easier to build.

Well, I have had a chance to build the 'endpoint' code and give it a try
on my system now. It seems to work pretty well, with three issues I
found in my quick tests and code reading:

1. SBP-2 disks vanishing stay in /proc/scsi/scsi

When I killed the endpoint code, or unplugged the remote node, I still
had the SBP-2 disk registered as a SCSI device.

This is fine when, for example, a bus reset is in progress, but not
ideal if I have unplugged the device.

Is there some interface I am missing (Linus kernel 2.6.0-test6) to let
me tell the SBP-2 subsystem that the disk is gone forever?


2. endpoint does not support large files/devices.

The key application I have in mind for the endpoint code is to replace
NFS in exporting large RAID arrays to my central server from the nodes
they run on, and hopefully improving performance and/or reliability in
the process.

It looks to me like there is a reasonable degree of work in getting
endpoint up to speed for files larger than 2, or possibly 4, GB in size.

Has this been looked at by the authors, or am I missing something in
terms of support?  It doesn't look like there is any 64-bit file stuff
in the code.


3. Nothing like a roadmap for the code. 

This makes it a bit hard to understand the system on first glance,
though the code is nicely clean and modular.

It looks like most of the work is in the librbc library, with a few
changes outside it if the API has to change for the larger values.

Is this roughly correct?

   Daniel

-- 
The sexual revolution is over and the microbes won.
        -- P. J. O'Rourke, _Give war a chance_, 1992



