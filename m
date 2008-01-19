Message-ID: <4792823F.4070504@redhat.com>
Date: Sat, 19 Jan 2008 18:05:35 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] increase login orb reply timeout
References: <47916B89.2060900@redhat.com>
	<tkrat.53606c8d2165e248@s5r6.in-berlin.de>
In-Reply-To: <tkrat.53606c8d2165e248@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> On 18 Jan, Jarod Wilson wrote:
>> The old ieee1394 stack had a login orb reply timeout value of 20s. The juju
>> firewire stack has a value of 2s for all management orbs. The short timeout
>> doesn't leave time for a fair number of devices to reply to login requests,
>> particularly when plugged in before they're powered up. Simply increasing the
>> login timeout in the juju firewire stack gets a fair number of devices working
>> much more reliably.
> 
> Jarod, many thanks for finding this.  Curious that nobody noticed this
> difference between sbp2 and fw-sbp2 earlier.
> 
> But enough with the praise, on to the criticism. :-)

:D

>> Note that per the spb2 spec, section 7.4.8, its possible for a device's config
>>  rom to specify a timeout value, but upon inspection, most devices don't
>> provide one,
> 
> *All* my SBP-2 devices provide Unit_Characteristics.

Hrm. Kristian, are we sure csr-dump[*] is reading the mgt_ORB_timeout
correctly?... :)

[*] http://cgit.freedesktop.org/~krh/juju/tree/test/csr-dump.c


> Granted, the spec is not 100% clear whether Unit_Characteristics is
> mandatory or optional.  But the vast majority of firmware authors
> actually decided to stay on the safe side and provide one.
> 
> Note though, the firmwares which desire more than 20 seconds (those on
> the Oxsemi bridges and the PL3507, with 60*500ms and 64*500ms
> respectively) don't actually need that much timeout during login because
> their firmwares are clever enough to
>   - leave the config ROM blank during power up of the attached IDE
>     devices,
>   - signal a bus reset when the IDE devices are ready,
>   - then deliver login status quickly after the initiator's request.
> 
> So, sbp2's 20 seconds timeout is enough for all these devices in
> practice.

Okay, I definitely have to revisit the devices I've got. Though I don't think
I have anything left that isn't working w/the timeout bumped to 20 anyway
(except certain combos of drives and controllers that hit the 'giving up on
config rom' problem, which I'm hoping to poke at more this weekend, if not
Monday).


>> so we won't really buy much by spending the cycles to look for it
>> and validate it versus having reasonable timeouts we specify ourselves. If
>> anyone comes up with a device that takes longer than 20 seconds for login, and
>> it says to expect that in its config rom, we should definitely revisit, but
>> until then, probably not worth the effort.
> 
> I basically agree to this and to Kristian's respective comment in the
> Fedora bugzilla entry.  However, there are more aspects to this.  What
> if the firmware really expects the initiator to honor that timeout when
> it gets a task management ORB?  We currently don't send those, but we
> should keep it in mind if we ever start to use them.  Another example is
> "reconnect failed -- try login instead"

Yeah, its definitely something to keep in mind.

> Also, we as driver authors prefer that firmware authors honor the spec,
> instead of doing what they think is practical or implementing only the
> bare minimum which happens to work just so with a certain widely used OS
> from the Dark Side.  Vice versa, we as driver authors should also stick
> to the spec (as long as actual practice doesn't conflict with the specs)
> in order to avoid unexpected breakage.

Good point.

> Anyway, this is all quite theoretical.  Now to your patch submission.
> 
> First of all, try to send patches inline.  This allows to easily quote
> the patch when replying.  (It also simplifies the import of the patch,
> but since we don't have a high frequency of submissions here I don't
> really care about that aspect.)
> See linux/Documentation/email-clients.txt for how to trick your MUA into
> sending the preferred format.

Hrm, gpg-mime sigs seem to be mucking with my emails. I have sigs turned off
for our internal submission list, and everything seems to behave as far as
being able to directly apply mbox files and quote code... Okay, I think I have
tbird adjusted appropriately now.

> Furthermore, if a patch is known to fix something, it is useful to
> describe in the changelog what it fixed.  If applicable, this can be a
> bug tracker reference.  Usually I try to characterize a fix already in
> the subject line which is the only line to appear in git shortlogs. The
> description of the fix may very well be in layman's terms so that
> outsiders are ably to judge whether they might benefit from this update.

Gotcha, will do.

> And finally the obligatory style nitpicking:  There are different
> schools regarding
> 
> 	if {
> 		expression;
> 		expression;
> 	} else
> 		expression;
> vs.		
> 	if {
> 		expression;
> 		expression;
> 	} else {
> 		expression;
> 	}
> 
> linux/Documentation/CodingStyle recommends (mandates?) the latter, and
> fw-sbp2.c already follows the latter.

Huh, I could have sworn that checkpatch.pl complained if one did the latter.
Could be checkpatch that needs fixing though. :)

> So, unless you object, I'm going to submit the patch modified as below.

One minor tweak if you haven't already submitted it, but its inconsequential
to the actual code... So no objections.

> BTW, I asked myself whether this patch is good to push to Linus before
> he releases 2.6.24.  The patch is a noticeable improvement, and I didn't
> notice any adverse effect during my few tests today.  However, since the
> effects in light of fw-sbp2's current single-threaded workqueue scheme
> are probably not fully explored yet, I'm going to send the patch only
> after 2.6.24 was released.  It's quite late before the release, and the
> patch is not a regression fix, except for those who migrated from sbp2
> to fw-sbp2.

Works for me. We'll obviously carry the patch in Fedora kernels, but we're
really the only distro pushing the new stack, and I presume many folks testing
juju on other distros are tracking the linux1394 git tree anyhow.


> Again, thanks a lot for finding this fix.

"Sometimes even a blind squirrel finds a nut." :)


> From: Jarod Wilson <jwilson@redhat.com>
> Subject: firewire: fw-sbp2: increase login orb reply timeout, fix "failed to login"
> 
> Increase (and rename) the management orb reply timeout value

s/management/login/ was the only thing I'd change.


-- 
Jarod Wilson
jwilson@redhat.com




