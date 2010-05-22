Message-ID: <4BF7DE66.7000702@s5r6.in-berlin.de>
Date: Sat, 22 May 2010 15:38:46 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Removal schedule of the ieee1394 kernel drivers
References: <201005221152.o4MBqLFO011927@mercury.physics.adelaide.edu.au>
In-Reply-To: <201005221152.o4MBqLFO011927@mercury.physics.adelaide.edu.au>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net

Jonathan Woithe wrote:
> Stefan Richter wrote:
> 
>> How about we schedule the ieee1394 kernel stack for removal in 2.6.36?
>> This is going to be released in about 5...6 months (in about 2.5...3
>> months if you count 2.6.36-rc1).
> 
> I would prefer that the functionality of FFADO under the new stack was known
> to be at least as good as under the old stack before the old stack was
> scheduled for removal.  Currently the situation regarding ffado and the new
> stack is *way* too confusing and contradictory.  It's not hard to find posts
> where people say the new stack works great, but it's no harder to find an
> equal number of posts from people for whom the new stack is somewhere
> between "intermittantly glitchy" and "completely unusable".

True, although it is important to find out whether these reports are
about 1:1 comparisons of a dual stack installation with the
ieee1394/firewire kernel drivers as the _only_ variable in the comparison.

[The big issue with FFADO is that there are still too many variables in
the equation/ too many weak links in the chain of which each one can
destroy reliability, and it is often hard or impossible to tell which
one it was.  Last time I checked, FFADO was unusable on a stock Linux
(e.g. somebody reminded me recently that my root FS still uses the BKL)
which is why FFADO is the only major use case that I still do not
regularly test myself, besides IP over 1394.]

> In addition, recent posts on the ffado website basically say that the new
> stack still doesn't work with ffado (or at the very least gives an ambigious
> answer for new users):
> 
>   Is ffado running with the new firewire stack?
> 
>   The answer is kind of yes. ... The other answer is still no.

Actually, an announcement of a concrete removal schedule is among else
meant to help reduce confusion of that sort.

BTW, what is holding up a v2.0.1 release of your v2.0 branch?  That
would make the answer to above question as simple as it possibly can
get:  The answer is YES if you have
  - FFADO v2.0.1 or higher
  - libraw1394 v2.0.5 or later (newest is recommended, 2.0.5 is current)
  - kernel 2.6.32 or later (newest is recommended, 2.6.34 is current)

Note how 2 out of 3 of the mentioned projects manage to get bug fixes
pushed from their repos out into actual releases in a fairly timely
manner.  ;-)

> Admittedly one of the issues is that libraw1394 2.0.5 is required if the new
> stack is to be used, and AFAIK only the very recent distributions have
> picked this up.  I note that Ubuntu Studio 10.04 is still shipping
> libraw1394 2.0.4 and thus isn't ready to run ffado under the new stack
> without also upgrading this library.  This creates a problem; if the old
> stack is removed in 3-6 months, even the distributions which are "current"
> today will have ffado broken by a kernel upgrade, forcing the user to
> upgrade libraw1394 at the same time.

Slow uptake of libraw1394 updates by distributors is a bit of a pity.
Dan's versioning scheme really says what's in the box:  The v2.0.x are
no-new-feature bug-fix-only releases whose chance of regressions are
very low.

If your distributor ships libraw1394 v2.0.[0-4], then kindly ask him to
update to v2.0.5.  This is an update that can be pushed out as a bug fix
at any time during the lifetime of a supported distro version, without
the need to rebuild any dependent packages.

If your distributor still ships v1 of the library, then this is a not
too difficult to repair problem:  There is no difference between v1 and
v2 except for
  - juju compatibility as the only added feature,
  - removal of very old undocumented deprecated API elements that do
    in fact not work on kernels from Q4/2007 and newer.
Which means the v1 -> v2 upgrade procedure is:  Compile-test all
libraw1394 dependent packages; if any of them fails due to a missing
raw1394 function, then disable 1394 functionality of this package (or
discontinue the package if it doesn't have a respective configure
switch; this package does not work anymore on all but ancient kernels).
So a v1->v2 libraw1394 migration could be a hassle, but I think all
semi-recent distributions that do ship libraw1394 are on v2 now.  There
are exceptions like MEPIS which appears to ship a funny mixture of
Debian Lenny and Debian Squeeze (and Ubuntu and own packages).

> Now arguably this isn't a major issue
> - if you have the knowledge and need to upgrade the kernel a userspace
> library upgrade shouldn't be an issue.  But it still makes me a little
> uncomfortable - I can see numeous support issues cropping up as a result of
> this if the removal is done as soon as 2.6.36.

If a user receives kernel 2.6.36 (Q4/2010) from his distributor, isn't
there some hope that this distribution also contains libraw1394 v2.0.5
(Q4/20009) or later?  If not, see above; file a bug with the distributor.

Sure, the MEPIS example clearly contradicts this, but that one is a
clear case of a mix-up.  (sys-libs/libraw1394 is a low-level library; it
is not advisable to mix a kernel and low-level libraries from two
different generations of Debian.)

> In summary, I don't believe the old stack should be scheduled for removal
> until these issues have been sorted and it can be said with absolute
> confidence that ffado works under the new stack.
> 
> For what it's work I'm still developing ffado under the old stack.  There
> appears to be far too much uncertainty surrounding the new stack at present
> and quite frankly I don't have the time to waste chasing issues which may
> turn out to be caused by problems in the new stack.

To weed out this class of potential problems we need a generation of
distributions that ship old and new drivers in parallel _but enable the
new ones per default_.  Does Debian Squeeze a.k.a. Testing do so?
Ubuntu 9.10 and 10.4 ship both stacks but enable the old one per default
and alas appear to load ohci1394 in initrd.
https://bugs.launchpad.net/ubuntu/+source/kino/+bug/6290/comments/77

So how do we get such a generation of distributions?  Clearly only if we
very clearly communicate that the ieee1394 stack is going to be removed
_at a defined point in time_, and that now is the time to ship the
firewire stack as the default.

Also remember that among the goals of this rewrite of Linux' IEEE 1394
subsystem is to get to a more robust stack, including more robust
FireWire audio.  To proceed at this path, the new stack must become the
default in distributions _now_, with the old one installed as a fallback
for 1:1 comparisons (or disabled if a distributor dislikes a dual stack
installation).

So, assuming the best case that we get such a generation of
distributions, on a silver tablet --- let's examine what kernel versions
will appear in distributions that are to be released in the second half
of 2010.  Will they be based on 2.6.36 already?  (2.6.33 was released
end of 02/2010, 2.6.34 mid of 05/2010, 2.6.35 and 2.6.36 can be expected
in 08/2010 and 10...11/2010 respectively if Linus maintains the release
frequency of the last two years.)

A more realistic assumption is that only very few distributions will
ship such an ideal setup, and 90% of the part of the FFADO users who do
not compile own kernels will have a kernel installed where the old
drivers are default or the only ones --- until the distributor updates
to an upstream version that does not contain the old drivers anymore at all.

> If I as a developer am
> confused as to the real situation, imagine what it must be like for an
> interested potential user.
> 
>> Is there any big TODO that should be resolved before removal of the old
>> stack?  I don't think so.
> 
> The situation of FFADO's behaviour needs to be unambiguously determined and
> any issues which are identified need to be addressed.  Admittedly this isn't
> directly related to the kernel driver itself, but while there is
> demonstrated need for the old stack to remain in order to support an
> important part of userspace infrastructure I don't think its removal should
> be scheduled.

Again, IMO we need a target removal date (or, as proposed, a target
release) in order to get there.

It was a Red Hat and Fedora developer who fixed juju drivers and
libraw1394 to work with FFADO.  Incidentally, Red Hat and Fedora were
the _only_ distributions at that time that shipped juju (and they
repaired it although they did not even ship FFADO then).

Surely one of the major reasons that no other distro shipped juju until
recently is because I never made a clear recommendation in favor of juju
until 2.6.33-rc3.  And in turn I never gave such a recommendation
because there were known unresolved issues with FFADO until then --- a
catch 22 from which we broke out only because Jay finally went through
with debugging and fixing the issues.  Now we must break out of the
current catch 22 of distros not shipping juju as the default stack. And
for that I am convinced a removal date in the not too distant future
must be set.

Note that if something really serious happens in the meantime, nobody
would prevent us from letting the removal slip past the planned time.

>> PS:  It is too late to remove it in 2.6.35 already, as 2.6.35's merge
>> window is already open since last weekend.
> 
> For the reasons stated above I think 2.6.35 would have been *way* too early,
> especially since there's been no formal warning about it.

(Sure, the removal cannot be done without a prior announced schedule
with suitable lead time.)
-- 
Stefan Richter
-=====-==-=- -=-= =-==-
http://arcgraph.de/sr/



