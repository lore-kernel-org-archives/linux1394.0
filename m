Message-ID: <47612BE2.2070801@s5r6.in-berlin.de>
Date: Thu, 13 Dec 2007 13:56:02 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: what to do with hpsb_lock
References: <6d5911bf0712130148q4e160ad3pb38bc82204c8bca6@mail.gmail.com>
In-Reply-To: <6d5911bf0712130148q4e160ad3pb38bc82204c8bca6@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ben@bbackx.com
Cc: linux1394-devel@lists.sourceforge.net

Ben Backx wrote:
> I'm updating some old source code and I came across a function call to
> hpsb_lock. This function is no longer in the header files, but still in
> ieee1394_transactions.c, although none of the kernel functions is using it.

It was enclosed by "#if 0...#endif" and removed from the header by this
commit before Linux 2.6.12:
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commit;h=9ac485dc37b6336c5bf694f9933f43684fd1fd1e
(I suppose Adrian Bunk was the author of the patch, contrary to the git
commit data.)¹

> Now I'm wondering: can I still safely use this function? I think not, since
> it's no longer in the header file (ieee1394_transactions.h), but then comes
> the next question: was this function replaced by another one? Or is there
> some other way to use a similar function?

It was nowhere called at the time of the commit.  That's the reason for
enclosing it into the #if 0 block.  We should actually delete the whole
#if 0 block since we won't add a callsite of hpsb_lock to mainline
ieee1394 anytime soon.¹

You can use the function nevertheless.  Of course you have to revert the
#if 0 thing to get the function.  I just checked that this still
compiles in Linux 2.6.24-rc4.  You should however inspect the code
whether it's still working at all.  That means you have to check whether
the functions which are called from hpsb_lock hace still have the same
semantics like in the old kernel from where you are porting from.  (They
have at least still the same function prototypes, otherwise I would get
a compiler warning or error...)

----------
¹) If anyone wonders how I found the commit:  I looked it up with qgit.
Can also be done with git-blame.

²) Unless you submit your project for inclusion into mainline, which is
generally encouraged even if the hardware you are driving is extremely
rare and nowhere sold, and/or there are only few users of it.  However,
there are some additional considerations for submission of FireWire drivers:
  a) Could the driver also be implemented in userspace?  (On top of
     libraw1394, libdc1394, ffado, the video1394 ABI, or the new
     firewire-core ABI.)
  b) If it has to be a kernel driver or has clear benefits from being a
     kernel driver rather than userspace driver, shouldn't the driver be
     implemented as part of the new alternative firewire stack?
     (drivers/firewire/ instead of drivers/ieee1394/.)
-- 
Stefan Richter
-=====-=-=== ==-- -==-=
http://arcgraph.de/sr/



