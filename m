From: Ben Collins <bcollins@debian.org>
Subject: Re: Deadlock appears fixed
Message-ID: <20030209012936.GD2522@phunnypharm.org>
References: <20030208185740.GB2583@plasma.fission.fusion.megatomic.com>
Mime-Version: 1.0
In-Reply-To: <20030208185740.GB2583@plasma.fission.fusion.megatomic.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  8 17:32:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: James Klicman <james@klicman.org>
Cc: linux1394-devel@lists.sourceforge.net

> Ending clean XFS mount for filesystem: sd(8,81)
> ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
> ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
> ieee1394: sbp2: aborting sbp2 command
> Write (10) 00 07 01 77 c1 00 00 20 00 
> ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
> ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
> ieee1394: sbp2: aborting sbp2 command
> Write (10) 00 08 93 7d 79 00 00 08 00 
> ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
> ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
> ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
> ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
> ieee1394: sbp2: aborting sbp2 command
> Read (10) 00 01 1e fb 5f 00 00 08 00 
> ieee1394: sbp2: aborting sbp2 command
> Write (10) 00 06 0d 18 e1 00 00 10 00 
> ieee1394: sbp2: aborting sbp2 command
> Test Unit Ready 00 00 00 00 00 
> ieee1394: sbp2: reset requested
> ieee1394: sbp2: Generating sbp2 fetch agent reset

I got this aswell. I fixed it be doing sbp2_max_outstanding_cmds=32 when
I loaded the sbp2 module. Could be we need to do this by default.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



