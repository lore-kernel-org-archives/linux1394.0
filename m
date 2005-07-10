Message-ID: <42D19E4C.9040201@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: (summary) Re: changes to ieee1394/sbp2 outside of linux1394.org
References: <200507091237.j69Cbtrv003425@einhorn.in-berlin.de> <1120922306.5008.5.camel@mulgrave> <20050709230656.GS29099@phunnypharm.org> <20050710033431.GB13883@havoc.gtf.org> <20050710043645.GF2972@phunnypharm.org> <1121009100.5078.4.camel@mulgrave> <42D15C28.5030705@s5r6.in-berlin.de> <1121019274.5078.22.camel@mulgrave> <42D18171.8050207@s5r6.in-berlin.de> <20050710202734.GI14956@phunnypharm.org> <42D191F7.8030506@s5r6.in-berlin.de> <42D19BF8.9080507@s5r6.in-berlin.de>
In-Reply-To: <42D19BF8.9080507@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jul 10 15:18:43 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: SCSI Mailing List <linux-scsi@vger.kernel.org>, linux1394-devel@lists.sourceforge.net
Cc: Ben Collins <bcollins@debian.org>, James Bottomley <James.Bottomley@SteelEye.com>, Jeff Garzik <jgarzik@pobox.com>

To wrap it up for today...:
>> Ben Collins wrote:
>>> So you're saying that generally, everything is working ok now,
>>> atleast where RBC is concerned?
...
> all the three disks of mine that claim to be  TYPE_RBC work
> (...WRT the new command and response conversion code path).

And as mentioned, all of my three TYPE_ROM and one out of two
TYPE_DISK devices do work. The hotplug scripts should be made
aware of the new TYPE_RBC though.

The one TYPE_DISK that does not work fails catastrophically:
The system reboots shortly after the initial inquiry.
-- 
Stefan Richter
-=====-=-=-= -=== -=-==
http://arcgraph.de/sr/



