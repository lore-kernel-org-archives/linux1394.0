Message-ID: <467068F5.8060007@s5r6.in-berlin.de>
Date: Thu, 14 Jun 2007 00:00:21 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: My initial juJu testing results
References: <200706122233.40989.dan@dennedy.org>
	<466F92FC.501@s5r6.in-berlin.de>
	<200706131428.21994.dan@dennedy.org>
In-Reply-To: <200706131428.21994.dan@dennedy.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Dan Dennedy wrote:
> On Tuesday 12 June 2007 11:47:24 pm Stefan Richter wrote:
>> Dan Dennedy wrote:
>>> I am using the juju branch of the linux1394-2.6 git repo (2.6.21-rc3)
>> I didn't update the Juju branch anymore since it was pulled by Linus
> 
> The libraw1394 juju branch does not work with the master branch (API 
> incompatibile) of the linux1394-2.6 repo.

There were some last-minute ABI changes, yes...  I didn't realize they
were incompatible on x86.  Or is it just that headers aren't found due
to file renames?  I haven't used the userspace ABI myself yet, sorry.
It is supposed to remain stable from 2.6.22 on though, API/ABI-wise.

>> before 2.6.21-rc1.

(I actually meant "before 2.6.22-rc1", after 2.6.21.)

>> So there are already some updates in Linus' tree
>> which are not in the branch.
>> http://marc.info/?l=linux1394-devel&m=118030235629835
> 
> Is the for-linus compatible with libraw1394-juju?

What's right now in the for-linus branch is identical with what is in
Linus' latest -rc.  The master branch is only a few patches ahead of
this, none of them affect the character device interface.  IOW if master
is incompatible, then for-linus is so too.

> One of my initial goals is to create a posting on the website to explain to 
> document juju so we can get more people testing or ready to test updates.

I too wanted to gather the facts for a Juju mini-howto (and at least do
some simple tests with gscanbus) to be prepared for the 2.6.22 release.
Alas I don't get things done as swiftly as I'd like at the moment.
-- 
Stefan Richter
-=====-=-=== -==- -==-=
http://arcgraph.de/sr/



