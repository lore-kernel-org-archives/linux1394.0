From: Ben Collins <bcollins@debian.org>
Subject: Re: scsi command never finish in sbp2.c?
Message-ID: <20030620001702.GN542@hopper.phunnypharm.org>
References: <3EF1854B.9010307@exavio.com.cn> <20030619222056.GJ542@hopper.phunnypharm.org> <3EF2CF80.6090608@exavio.com.cn>
Mime-Version: 1.0
In-Reply-To: <3EF2CF80.6090608@exavio.com.cn>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 18:27:14 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Yao <peter@exavio.com.cn>
Cc: linux1394-devel@lists.sourceforge.net

> >How can they complete if they are removed? SBP-2 can neither send nor
> >recieve during a reset.
> >
> 
> Some similar lines are following those lines, but set the return code to 
> DID_BUS_BUSY to let scsi layer do a retry. I think this is the correct 
> action.
> 
> "
> 	/*
> 	 * If a bus reset is in progress and there was an error, complete
> 	 * the command as busy so that it will get retried.
> 	 */
> 	if (!hpsb_node_entry_valid(scsi_id->ne) && (scsi_status != 
> SBP2_SCSI_STATUS_GOOD)) {
> 		SBP2_ERR("Completing command with busy (bus reset)");
> 		SCpnt->result = DID_BUS_BUSY << 16;
> 	}
> "

Actually it may be more correct to have a wait queue for bus resets so
things can sleep till the bus reset completes. SBP-2 can sleep with a
timeout. Atleast, that makes more sense to me.

Also, James may have had a good reason for doing what's already in
there.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



