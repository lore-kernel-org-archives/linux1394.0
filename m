Message-ID: <441CA49F.1070505@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC] Broken SBP-2 devices
References: <m33bhll3k9.fsf_-_@localhost.localdomain>	<m3hd5y8q13.fsf@localhost.localdomain> <m3mzfq6lh6.fsf@localhost.localdomain>
In-Reply-To: <m3mzfq6lh6.fsf@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar 18 16:25:04 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathieu Chouquet-Stringer <ml2news@free.fr>
Cc: linux1394-devel@lists.sourceforge.net

Mathieu Chouquet-Stringer wrote:
> Alright so 2.6.12 works (well sort of):
...
> SCSI device sda: 117210240 512-byte hdwr sectors (60012 MB)
...
> end_request: I/O error, dev sda, sector 117210229
...

OK, 2.6.12 also gets one sector too many. Seems to be another one of 
those more obscure problems which take some time to get reported here.
-- 
Stefan Richter
-=====-=-==- --== =--==
http://arcgraph.de/sr/



