From: Erik Andersen <andersen@codepoet.org>
Subject: Re: sbp2 and bad sectors don't mix
Message-ID: <20030425122800.GA25570@codepoet.org>
Reply-To: andersen@codepoet.org
References: <20030425053053.GA20202@codepoet.org> <20030425081307.GB417@phunnypharm.org> <20030425082913.GA22389@codepoet.org> <20030425120220.GA25017@codepoet.org> <20030425115102.GB492@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030425115102.GB492@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 25 05:40:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Fri Apr 25, 2003 at 07:51:02AM -0400, Ben Collins wrote:
> > That worked a bit better.  It didn't kernel panic, but the scsi
> > drive did end up disappearing on me and a "device set offline"
> > message showed up in the kernel logs...
> 
> I think that's the correct thing then. If not, then it's the SCSI layer
> to change. SBP-2 just does what the SCSI layer asks of it.

I guess I'll need to teach the scsi layer a lesson on error
handling.  A few bad sectors is not a good reason to take a 
drive offline.  But as you say, it is no longer a 1394 problem.

 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



