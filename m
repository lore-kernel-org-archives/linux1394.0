Message-ID: <3FBB96C7.8020702@exavio.com.cn>
From: Peter Yao <peter@exavio.com.cn>
MIME-Version: 1.0
Subject: a question about hpsb_get_tlabel in branch 2.4
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 19 00:08:17 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,
It may block in hpsb_get_tlabel when no tlabel available. But in
sbp2scsi_queuecommand interrupt is disable by spin_lock_irqsave before
calling into hpsb_get_tlabel. Will it lead to system hang when there is
no tlabel available?
Just a question of mine, i did not do any test on it.

thanks,




