Message-ID: <3EF2CF80.6090608@exavio.com.cn>
From: Peter Yao <peter@exavio.com.cn>
MIME-Version: 1.0
Subject: Re: scsi command never finish in sbp2.c?
References: <3EF1854B.9010307@exavio.com.cn> <20030619222056.GJ542@hopper.phunnypharm.org>
In-Reply-To: <20030619222056.GJ542@hopper.phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 18:12:02 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Ben Collins wrote:
> On Thu, Jun 19, 2003 at 09:41:31AM +0000, Peter Yao wrote:
> 
>>i found below lines in sbp2scsi_complete_command@sbp2.c of branch 2.4:
>>"
>>        /*
>>         * If a bus reset is in progress and there was an error, don't
>>         * complete the command, just let it get retried at the end of the
>>         * bus reset.
>>         */
>>        if (!hpsb_node_entry_valid(scsi_id->ne) && (scsi_status != 
>>SBP2_SCSI_STATUS_GOOD)) {
>>                SBP2_ERR("Bus reset in progress - retry command later");
>>                return;
>>        }
>>"
>>
>>This can cause a scsi command never finish and timeout. Should these 
>>lines be removed?
> 
> 
> How can they complete if they are removed? SBP-2 can neither send nor
> recieve during a reset.
> 

Some similar lines are following those lines, but set the return code to 
DID_BUS_BUSY to let scsi layer do a retry. I think this is the correct 
action.

"
	/*
	 * If a bus reset is in progress and there was an error, complete
	 * the command as busy so that it will get retried.
	 */
	if (!hpsb_node_entry_valid(scsi_id->ne) && (scsi_status != 
SBP2_SCSI_STATUS_GOOD)) {
		SBP2_ERR("Completing command with busy (bus reset)");
		SCpnt->result = DID_BUS_BUSY << 16;
	}
"




