From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2 and bad sectors don't mix
Message-ID: <20030425115102.GB492@phunnypharm.org>
References: <20030425053053.GA20202@codepoet.org> <20030425081307.GB417@phunnypharm.org> <20030425082913.GA22389@codepoet.org> <20030425120220.GA25017@codepoet.org>
Mime-Version: 1.0
In-Reply-To: <20030425120220.GA25017@codepoet.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 25 05:07:12 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Erik Andersen <andersen@codepoet.org>
Cc: linux1394-devel@lists.sourceforge.net

> That worked a bit better.  It didn't kernel panic, but the scsi
> drive did end up disappearing on me and a "device set offline"
> message showed up in the kernel logs...

I think that's the correct thing then. If not, then it's the SCSI layer
to change. SBP-2 just does what the SCSI layer asks of it.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



