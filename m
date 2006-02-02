Message-ID: <43E30990.9070901@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fw: [Bugme-new] [Bug 5998] New: oops on mount "kernel access
 of bad area, sig: 11 [#1]"
References: <20060202150719.0dafc8ae.akpm@osdl.org> <43E306AC.60004@s5r6.in-berlin.de>
In-Reply-To: <43E306AC.60004@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb  2 23:47:02 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux-scsi@vger.kernel.org
Cc: johnstul@us.ibm.com, Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

I wrote:
> Perhaps one or the other or both places in sbp2 need to take the
> Scsi_Host's host_lock.

...well, or rather not, as far as I am now recalling of what host_lock 
actually protected the last time I checked...
-- 
Stefan Richter
-=====-=-==- --=- ---==
http://arcgraph.de/sr/



