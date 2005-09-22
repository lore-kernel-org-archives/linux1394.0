Message-ID: <43333A19.20001@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2 SVN vs Linus differences
References: <20050922213815.GY1114@conscoop.ottawa.on.ca> <20050922211313.GA25773@swissdisk.com>
In-Reply-To: <20050922211313.GA25773@swissdisk.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep 22 16:13:32 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Ben Collins <bcollins@debian.org>, Jody McIntyre <scjody@modernduck.com>

Ben Collins wrote:
> On Thu, Sep 22, 2005 at 05:38:15PM -0400, Jody McIntyre wrote:
> 
>>There are many differences between sbp2.[ch] in SVN and Linus's tree.

Don't worry. It's mostly the move of RBC conversion out of sbp2 into the 
SCSI subsystem's upper layers. SVN had it (Al Viro's initial patch plus 
Ben's additional cleanups), Linus' tree does not.

As I mentioned I will create an updated diff against the latest mainline 
-rc or -mm that catches all of these remaining differences soon. That 
patch has big potential for compatibility regression, therefore it 
should reside in -mm for a while. (Actually that stuff initially let my 
system reboot immediately when I connected a quirky disk; however last 
time I checked this most critical bug seemed to be fixed in the SCSI 
subsystem; issues with that disk remain. I'm also unsure about CD-ROMs, 
which is why I really hope to get the patch out soon to get it tested.)

>>I posted two of the obvious ones here (and will check them into SVN when
>>it comes back up) but there are many others.
> 
> I wouldn't check anything into SVN at the moment. I plan on stopping
> development in that tree and switching to git.
> 
> Let's keep Linus' tree as the primary right now. Just merge all of our
> outstanding things there.

I agree with Ben.

Although it is very desirable to keep as much history of linux1394.org's 
Subversion repo as managable. One way to do this would be to sync that 
repo with mainline as soon as the pending patches were merged (but not 
revert the RBC changes).

However the svn-commits archive might also suffice for future reference 
if an import of the complete old repo should become too difficult.

>>Stefan, can you look into the situation?  It appears not all of the
>>changes in your 03 patch are in SVN,

Yes. I added sbp2util_node_is_available, sbp2scsi_slave_alloc, and 
sbp2scsi_slave_destroy later. And a tiny but relevant change in SCSI 
core's API occured between 2.6.13 and 2.6.14-rc that is accounted for in 
the patch 03.

Furthermore, the patches
[PATCH 2.6.14-rc1 4/13] ieee1394/sbp2: safer default parameter
[PATCH 2.6.14-rc1 5/13] ieee1394: fix for device detection
[PATCH 2.6.14-rc1 6/13] ieee1394: trivial optimization
were not present in the Subversion repo. (But they were tested, 
especially 5/13 which got exposure on linux1394-user and to people who I 
knew had affected hardware.)

And, as you noticed, the -Wundef compile warning fix was added to Linus' 
tree in a different way. Ditto the fix for signed char/ unsigend char 
ambiguity in ieee1394_core.h. These differences are nonessential and may 
stay like they are in Linus' tree.

>>but there are other changes as well.

The RBC changes.

>>I will check through the history of Linus's tree when I get the chance.

http://www.kernel.org/git/?p=linux/kernel/git/torvalds/linux-2.6.git;a=history;f=drivers/ieee1394

Some of the changes after the sync on 2005-07-10 went into Subversion 
too, the newer ones did not. Unless I made a mistake, everything except 
for sbp2.[ch]'s RBC changes has been taken care of in the patches that I 
submitted.
-- 
Stefan Richter
-=====-=-=-= =--= =-===
http://arcgraph.de/sr/



