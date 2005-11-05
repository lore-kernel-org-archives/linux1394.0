Message-ID: <436CCCC3.10802@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 0/7] ieee1394 updates
References: <435B7411.3080704@s5r6.in-berlin.de> <43668952.6010708@s5r6.in-berlin.de> <20051103234406.GB3062@conscoop.ottawa.on.ca> <20051103225524.GA15620@swissdisk.com> <20051105053014.GK14318@conscoop.ottawa.on.ca> <436C7A97.8010706@s5r6.in-berlin.de> <20051105143323.GL14318@conscoop.ottawa.on.ca>
In-Reply-To: <20051105143323.GL14318@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov  5 07:18:44 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
> On Sat, Nov 05, 2005 at 10:25:43AM +0100, Stefan Richter wrote:
>>The first commitdiff (or at least its gitweb representation) is defective:
>>http://kernel.org/git/?p=linux/kernel/git/scjody/ieee1394.git;a=commit;h=34a462274880e49e7858c905ae8ebec2f336e468
> 
> That link works for me,

What I meant is that the diff contains some other unrelated commits, 
i.e. your sbp2 lock fix plus several of the commits before it (ARM CPU 
hotplugging, swiotlb branch merge and whatnot).

> as does
> 
> http://kernel.org/git/?p=linux/kernel/git/scjody/ieee1394.git;a=commitdiff;h=34a462274880e49e7858c905ae8ebec2f336e468;hp=06024f217d607369f0ee0071034ebb03071d5fb2
> 
> I have no idea what could be wrong.  Normally I'd guess it's slow to
> rsync from master.kernel.org, but I uploaded it over 24 hours before my
> post.
> 
> I also don't know why your two TYPE_RBC changes (patches 2 and 3) don't
> show.  The changes are in there (see
> http://kernel.org/git/?p=linux/kernel/git/scjody/ieee1394.git;a=blob;h=84875cd5a70dd9b55bd0fbd33545ddc9465fc2e6;hb=latest;f=drivers/ieee1394/sbp2.c
> )  I'll investigate...

Maybe you should start over with a fresh clone of Linus' tree after an 
update of your git tools...?

I didn't play with git myself yet, only heard that there are temporary 
problems with it now and then.
-- 
Stefan Richter
-=====-=-=-= =-== --=-=
http://arcgraph.de/sr/



