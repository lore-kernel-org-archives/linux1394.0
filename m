From: Ben Collins <bcollins@debian.org>
Subject: Re: scsi command never finish in sbp2.c?
Message-ID: <20030619222056.GJ542@hopper.phunnypharm.org>
References: <3EF1854B.9010307@exavio.com.cn>
Mime-Version: 1.0
In-Reply-To: <3EF1854B.9010307@exavio.com.cn>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 16:31:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Yao <peter@exavio.com.cn>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Jun 19, 2003 at 09:41:31AM +0000, Peter Yao wrote:
> i found below lines in sbp2scsi_complete_command@sbp2.c of branch 2.4:
> "
>         /*
>          * If a bus reset is in progress and there was an error, don't
>          * complete the command, just let it get retried at the end of the
>          * bus reset.
>          */
>         if (!hpsb_node_entry_valid(scsi_id->ne) && (scsi_status != 
> SBP2_SCSI_STATUS_GOOD)) {
>                 SBP2_ERR("Bus reset in progress - retry command later");
>                 return;
>         }
> "
> 
> This can cause a scsi command never finish and timeout. Should these 
> lines be removed?

How can they complete if they are removed? SBP-2 can neither send nor
recieve during a reset.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



