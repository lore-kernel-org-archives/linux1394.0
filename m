Message-ID: <43F0EED2.4000203@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: TYPE_RBC cache fixes (sbp2.c affected)
References: <20050516015955.GL1150@parcelfarce.linux.theplanet.co.uk> <43EA8128.9000205@s5r6.in-berlin.de> <20060208235415.GL27946@ftp.linux.org.uk> <43EDB35F.40709@s5r6.in-berlin.de>
In-Reply-To: <43EDB35F.40709@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 13 12:42:11 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux-scsi@vger.kernel.org
Cc: Al Viro <viro@ftp.linux.org.uk>, linux1394-devel@lists.sourceforge.net

I wrote:
[panic when attaching a INIC-2430F based 1394b SBP-2 disk]
> MODE_SENSE_10 seemed to be the trigger, as mentioned in 
> http://marc.theaimsgroup.com/?l=linux-scsi&m=112128914912105 .

The BLIST_MS_SKIP_PAGE_08 (skip_ms_page_8) flag avoids the panic.
I will continue to investigate...
-- 
Stefan Richter
-=====-=-==- --=- -==-=
http://arcgraph.de/sr/



