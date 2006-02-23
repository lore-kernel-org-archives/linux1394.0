Message-ID: <43FD7A6A.9060509@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2 patch release status
References: <43FB6383.9050302@s5r6.in-berlin.de> <20060223052315.GM3019@conscoop.ottawa.on.ca> <43FD70E5.5040006@s5r6.in-berlin.de>
In-Reply-To: <43FD70E5.5040006@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 23 01:05:02 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: =?ISO-8859-1?Q?Matthias_Bl=E4sing?= <matthias.blaesing@rwth-aachen.de>, linux1394-devel@lists.sourceforge.net

I wrote:
>>> I am not sure if "sbp2: prevent unloading of 1394 low-level driver" 
>>> is 2.6.16 material. It does prevent data loss --- and this is 
>>> actually the sole reason why I submitted the patch. But it is also 
>>> somewhat of an administrative change or feature change.
...
> Alas my sbp2 patch ref'counts ohci1394/pcilynx regardless whether a 
> device node (sdX, srX, sgX...) is actually in use or not; it only cares 
> for sbp2's login status. In contrast, the SCSI core maintains sbp2's 
> refcount depending on open device nodes. However I did not see a 
> possibility to do the same between sbp2 and 1394 low level.

PS: I promise to look closer into possible improvements, i.e. 1394 LLD 
module refcount reflecting device file usage. I'm afraid though it would 
involve kind of over-engineering, and I'm sure I won't come up with 
something before 2.6.16 goes final.
-- 
Stefan Richter
-=====-=-==- --=- =-===
http://arcgraph.de/sr/



