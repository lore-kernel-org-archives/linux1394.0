Message-ID: <432324D3.2040208@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Alter the scsi_add_device() API to conform to what users
 expect
References: <1126374249.4813.54.camel@mulgrave>
In-Reply-To: <1126374249.4813.54.camel@mulgrave>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Sep 10 11:25:16 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: James Bottomley <James.Bottomley@SteelEye.com>, SCSI Mailing List <linux-scsi@vger.kernel.org>

James Bottomley wrote:
...
> -	struct scsi_device *sdev;
> +	int error;
...

Side note: The most recent sbp2 at svn.linux1394.org (which is not in 
Linus' tree yet and probably also not in -mm) needs a different approach 
because the sdev is required in sbp2's .remove hook later. I will submit 
an according update to linux1394-devel when the time is rife.
-- 
Stefan Richter
-=====-=-=-= =--= -=-=-
http://arcgraph.de/sr/



