Message-ID: <461B2BC3.2000603@s5r6.in-berlin.de>
Date: Tue, 10 Apr 2007 08:16:35 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: patch ieee1394-rwsem-removal.patch added to gregkh-2.6 tree
References: <20070409230425.22546D27A75@imap.suse.de>	<461AD7DB.9030407@s5r6.in-berlin.de>
	<20070410002529.GA29275@suse.de>
In-Reply-To: <20070410002529.GA29275@suse.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Greg KH <gregkh@suse.de>
Cc: greg@kroah.com, linux1394-devel@lists.sourceforge.net, bcollins@debian.org

Greg KH wrote:
> On Tue, Apr 10, 2007 at 02:18:35AM +0200, Stefan Richter wrote:
>> This will clash with "ieee1394: deserialize nodemgr between several
>> hosts", currently in -mm.
>> http://git.kernel.org/?p=linux/kernel/git/ieee1394/linux1394-2.6.git;a=commitdiff;h=d7b358d78721c9759fda399e36f5b8fd076ad28d
> 
> How will it clash?  I don't see any thing that would conflict, what am I
> missing?

I could be wrong, but AFAIR races could be possible if I remove the
global mutex and the subsys.rwsem isn't there anymore.

...
>> > (When) do you plan to send ieee1394-rwsem-removal.patch upstream?
> 
> Once 2.6.21 is out.  I want to just drop that semaphore as people are
> using it incorrectly (i.e. it shouldn't be used at all).
> 
>> > Or would you prefer me to prepare something for the next merge window
>> > which replaces both of these patches?
> 
> Sure, that's fine with me, whatever is easier for you to do.

Looking at my calendar, I may not be able to get something sane &
working & tested together in time.  I'd say plan A is that you send off
your patch after .21 is out.
-- 
Stefan Richter
-=====-=-=== -=-- -=-=-
http://arcgraph.de/sr/



