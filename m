Message-ID: <3EF60B98.3050004@exavio.com.cn>
From: Peter Yao <peter@exavio.com.cn>
MIME-Version: 1.0
Subject: how should we complete scsi command when dead bit is set in status
 block?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 22 05:04:06 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

when dead bit is set in sbp2's status block, and the scsi status in 
status block is good , should we complete the scsi command with 
SBP2_SCSI_STATUS_GOOD(as the current code does)? Or the scsi status 
should be discarded and complete the scsi command as 
SBP2_SCSI_STATUS_BUSY to give it a retry? I did some tests and it seemed 
that we should do as the latter.

thanks.




