Subject: Re: oops report when unexpectedly disconnecting an SBP2 hard disk.
In-Reply-To: <20030618001149.GC542@hopper.phunnypharm.org> (Ben Collins's
 message of "Tue, 17 Jun 2003 20:11:49 -0400")
References: <87znkghq4p.fsf@enki.rimspace.net>
	<20030618001149.GC542@hopper.phunnypharm.org>
From: Daniel Pittman <daniel@rimspace.net>
Message-ID: <87el1sgnmg.fsf@enki.rimspace.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 17 18:51:20 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 17 Jun 2003, Ben Collins wrote:
> On Tue, Jun 17, 2003 at 09:58:46PM +1000, Daniel Pittman wrote:
>> I managed to suddenly pull my SBP2 hard drive tonight, to my dismay,
>> and got these. Kernel is: Linux gavroche 2.5.64 #2 Fri Mar 7 20:11:43
>> EST 2003 i686 GNU/Linux
>> 
>> 1394 is from the Linus tree of the time.  I don't care much about the
>> errors, but someone may find value...
> 
> For starters, 2.5.64 is pretty damn old :) Also, this oops occurs down
> in the scsi subsystem. SBP-2 calls scsi_remove_device() like it is
> supposed to, so the issue has to be in scsi not removing things down
> into the VFS and block layers.

I know that .64 is old, but finding a slack time to upgrade the machine
has been hard. :)

Is it work reposting this to the kernel list for the SCSI folks, or
should I just forget about it?

As mentioned, I am not concerned about the oops much as my machine was
in trouble anyway.

   Daniel

-- 
Ignorance breeds monsters to fill up the vacancies of the soul that are
unoccupied by the verities of knowledge.
        -- Horace Mann



