Message-ID: <3EF1854B.9010307@exavio.com.cn>
From: Peter Yao <peter@exavio.com.cn>
MIME-Version: 1.0
Subject: scsi command never finish in sbp2.c?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 18 18:43:08 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

i found below lines in sbp2scsi_complete_command@sbp2.c of branch 2.4:
"
         /*
          * If a bus reset is in progress and there was an error, don't
          * complete the command, just let it get retried at the end of the
          * bus reset.
          */
         if (!hpsb_node_entry_valid(scsi_id->ne) && (scsi_status != 
SBP2_SCSI_STATUS_GOOD)) {
                 SBP2_ERR("Bus reset in progress - retry command later");
                 return;
         }
"

This can cause a scsi command never finish and timeout. Should these 
lines be removed?




