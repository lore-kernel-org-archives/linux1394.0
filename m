Message-ID: <43670A2A.3010108@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 5/7] ieee1394: remove version strings
References: <200510312123.j9VLNoWZ001470@einhorn.in-berlin.de> <200510312030.46571.dan@dennedy.org>
In-Reply-To: <200510312030.46571.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 31 22:26:09 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Ben Collins <bcollins@debian.net>, linux1394-devel@lists.sourceforge.net

Dan Dennedy wrote:
> On Monday 31 October 2005 01:22 pm, Stefan Richter wrote:
>>Remove version strings from eth1394, ohci1394, sbp2.
>>Their version information is not trustworthy.
> 
> Can you explain this more? I have used them in the past and found them very 
> helpful (particularly in ohci1394). Is it because our svn is not being used 
> reliably any longer and differences between our tree and a kernel's?

Yes, that is the reason for the proposed patch.

My impression is that the Subversion repo won't come back again 
(reliably). At the moment, neither svn.linux1394.org nor 
svn.phunnypharm.org exist in DNS. But even while it was up and running, 
we were fairly bad in ensuring frequent updates from linux1394.org to 
mainline and vice versa.

I agree that the Subversion revision number was very helpful during the 
past. It would be nice to keep it that way or to replace it by an 
equivalent. But the Subversion revision actually was only meaningful 
during times when the repo was udated often && was pushed to mainline 
reasonably often.

I don't believe that we have the resources to establish such a routine 
again in forseeable time. It looks to me that the -mm patch series and 
Linus' releases and snapshots have to suffice now as (indirect) sources 
of version information. Anyway, this is of course just my opinion; I 
should have put "RFC" in front of the patch's subject.
-- 
Stefan Richter
-=====-=-=-= =-== ----=
http://arcgraph.de/sr/



