Message-Id: <200304282200.h3SM0kRo010796@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sbp2: initial bus scan gone
In-Reply-To: <20030428213110.GC7872@suse.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 28 15:02:01 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: olh@suse.de

On 28 Apr, Olaf Hering wrote:
>> > Using the old sbp2:
>> > 
>> >  - Load ohci1394
>> >  - Load sbp2
>> >  - Unload ohci1394
>> >  - ls /proc/scsi/sbp2
>> > 
>> > Instant crash. There's a dozen other combinations, some of which include
>> > devfs.
> 
> ohci1394 usage count is 0 all the time, rmmod will unload the module.
> I hope that is fixed now.

It is fixed as far as I have seen here. Sbp2 as a higher-level
driver does not depend on ohci1394 (or any other lower-level
driver), and it seems to be possible now to load and unload these
drivers independently as it should be, and as it has ever been
with the higher-level driver raw1394 AFAIK.
-- 
Stefan Richter
-=====-=--== -=-- ===--
http://arcgraph.de/sr/




