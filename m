Message-Id: <200402222307.i1MN7AvE010817@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Please confirm my svn checkout for 2.4
In-Reply-To: <1077476803.5367.79.camel@marksmusic.myvnc.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 22 15:15:02 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 22 Feb, Mark Knecht wrote:
> On Sun, 2004-02-22 at 10:15, Stefan Richter wrote:
>> > Checked out revision 1142.
>> The checkout is OK but if it is the fix for the brokeness depends
>> on the latter.
> 
> Stefan,
>    I'm sorry. I don't understand your comment.
> 
>    I'm running 2.4 kernels on Gentoo. I just want to check out the most
> up to date version of whatever the 1394 developers would call a
> 'production' driver stack. I don't want anything bleeding edge. Just
> whatever is up to date and stable for 2.4.

The branches/linux-2.4/ has been frozen for a while now WRT
features; only bug fixes go in. I use IEEE 1394 for nothing else
than SBP-2 and my impression is that nothing substantial has
changed after linux 2.4.21. However it is not a bad idea to check
out the newest driver sources for 2.4 if there are any problems
with a particular setup.

Bleeding edge would be the trunk (for kernel 2.6). The 2.4 branch
"stable" in two senses: Stability of features and behaviour; and
relatively reliable operation on common hardware in common appli-
cations. (No, I will not define 'common' now.)

>    Was that command correct?

The command was correct. (The ieee1394 directory generated and
populated by that command is of course meant to replace a
present linux-*/drivers/ieee1394/. The 2.4 kernel build system
requires a "make dep" after the replacement.)

>    BTW - that command works from my office Gentoo PC, but it will not
> work from my home Gentoo PC. Here's what I'm seeing at home:
> 
> mark@Wizard mark $ svn co
> svn://svn.linux1394.org/ieee1394/branches/linux-2.4/ ieee1394
> svn: Invalid diff stream: insn 1848 has non-positive length
> mark@Wizard mark $ 

I can only guess here. Perhaps this one is an outdated svn client.
If you have the same "svn --version" on both PCs, it could be a
firewall getting in the way. (Pretty strange error message though.)
-- 
Stefan Richter
-=====-=-=-- --=- =-==-
http://arcgraph.de/sr/




