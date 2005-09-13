Message-ID: <43276C2D.2000901@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ACPI S3 and ieee1394 don't get along
References: <200509131156.31914.lkml@kcore.org>
In-Reply-To: <200509131156.31914.lkml@kcore.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 13 17:20:21 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net
Cc: Jan De Luyck <lkml@kcore.org>, Pavel Machek <pavel@suse.cz>

Jan De Luyck wrote:
> after putting my laptop into S3 and reviving it at home, the firewire
> interface was unusable, no response when plugging in my external disk,
> loading sbp2 manually didn't trigger anything.
[...]
> I saw this thread:
> http://marc.theaimsgroup.com/?l=linux1394-user&m=111262313930798&w=2
> tho I'm not sure if it's relevant to this.

IEEE 1394 power management (i.e. management of bus power consumption or 
of other nodes' internal power states) is not related to ACPI suspend/ 
resume of the local controller AFAICS.

According to your log, the cause is to be looked for in ohci1394's 
purely hardware related parts or perhaps even outside of the ieee1394 
subsystem.
-- 
Stefan Richter
-=====-=-=-= =--= -===-
http://arcgraph.de/sr/



