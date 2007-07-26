Message-ID: <46A8F6B7.5080101@s5r6.in-berlin.de>
Date: Thu, 26 Jul 2007 21:32:07 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Bug#432614: dvgrab doesn't work on Debian since Linux 2.6.22
References: <200707252320.36169.schanzi_@gmx.de>
	<46A7EBC3.60305@s5r6.in-berlin.de>
	<200707262010.28973.schanzi_@gmx.de>
	<200707261144.17272.dan@dennedy.org>
In-Reply-To: <200707261144.17272.dan@dennedy.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Erik Schanze <eriks@debian.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, 432614-forwarded@bugs.debian.org, linux1394-user@lists.sourceforge.net

Dan Dennedy wrote:
> On Thursday 26 July 2007 11:10:28 am Erik Schanze wrote:
...
>> Stefan Richter <stefanr@s5r6.in-berlin.de>:
...
>>> Note:  These unsupported functions have been removed in kernel
>>> 2.6.23-rc1.
>> In the next version after integrating the new stack?
>> Uh, what a quick remove.
> 
> The API was marked as deprecated in libraw1394 and kernel for a long while 
> now. Again, dvgrab was transitioned off that API over 2 years ago.

Yes, raw1394's legacy iso requests have been scheduled for removal about
1.5 years before Kristian announced that he is working on an alternative
driver stack.  Meanwhile the removal was pushed back twice for reasons I
frankly don't exactly remember anymore.
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commit;h=a1446c7fb7610a7b417d8b2fadb6751f86ee833e
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commit;h=d0aef39f9b5941beb322924986ddee8c4903cd72
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commit;h=9868e0ec03fd4ac9cb3943e5dae0ad6a14faa5ff

libraw1394's counterpart functions to the legacy iso requests have been
deprecated since libraw1394 v1.1.0, 2004-11-30.

>>> If there are very good reasons to bring them back (I wouldn't know of
>>> any), please speak up so that I can send a reverting patch to Linus
>>> in time.
>> As far as I understand, it is the only chance for a working dvgrab in
>> Debian at the moment. It would be nice if one could delay the removal
>> until the stack is well prooven and a propper libraw1394 has been
>> released.
> 
> The deprecated raw1394 isochronous API and the new stack are 2 different 
> things. However, the new stack naturally does not implement the deprecated 
> API.

Indeed there is this and one other point that should be clarified:

  - The addition of the new stack and the removal of the legacy iso API
    are a priory unconnected.

  - Dvgrab 2.x does not use the legacy API anymore, but a more efficient
    isochronous ABI added to raw1394 and libraw1394 in 2002.  And dvgrab
    1.x (since 1.2) can use dv1394 alternatively to the raw1394 legacy
    API.  That is, neither dvgrab 2.x nor dvgrab 1.x cease to function
    after removal of the legacy iso requests.

But even though even dvgrab 1.x still works, switching to dvgrab 2.x (or
3 when it arrives) is recommended though /a/ because of its improvements
over 1.x and /b/ because then there is a transition path to the new
driver stack via libraw1394 update (which covers libraw1394's rawiso
interface, but neither the legacy iso API nor the dv1394 ABI).

>> Could you please stand up for delaying the removal?
> 
> If I did not mention it on the linux1394 mailing list (I thought I did)...

You did, and I too...

> in light of the new firewire stack, maybe we should not actually remove any 
> deprecated items in the ieee1394 stack and just let them go away when 
> ieee1394 is completely removed.

...asked the question whether we should change the removal plan (once
more) because the mainline merge of the new stack changed the situation
somewhat.

Of course I then forgot that we get feedback always only after the fact,
so I interpreted the silence on linux1394-devel, libdc1394-devel, and
lkml that there are no objections to proceed with the removal that was
planned since 2005.  And so I sent the removal patch to Linus at the
start of his 2-week merge window after 2.6.22 was released.

So, does anyone need the old deprecated, undocumented legacy iso
requests because you have software that you can't update but want to run
on kernel 2.6.23 or later (as opposed to e.g. a stabilized distributor
kernel or the 2.6.16.y series)?
-- 
Stefan Richter
-=====-=-=== -=== ==-=-
http://arcgraph.de/sr/



