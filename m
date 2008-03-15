From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH update] firewire: debug AT, AR, and selfID-complete events
Date: Fri, 14 Mar 2008 21:57:42 -0400
References: <tkrat.f96c4067f6a48f4a@s5r6.in-berlin.de>
	<200803121034.39583.jwilson@redhat.com>
	<47D7FE4D.5090107@s5r6.in-berlin.de>
In-Reply-To: <47D7FE4D.5090107@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200803142157.42684.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Wednesday 12 March 2008 12:01:17 pm Stefan Richter wrote:
> Jarod Wilson wrote:
> > Want to do that as a later follow-up patch, or roll it into this one and
> > post another update?
>
> I haven't committed to linux1394-2.6.git, hence I prefer to post an
> update rather than incremental patch.
>
> > (I'm fully prepared to sign off on either way after having
> > extensively used these patches the past several days...)
>
> BTW, if I get sign-offs/ acks/ test feedback on a patch before another
> patch update (but not before committing the final version to the
> upstream submission branch), I add those sign-offs etc. like this
>
>     S-o-b: Someone
>     S-o-b: Me (modified whitespace or something else trivial)
>
> or this
>
>     Initial changelog
>
>     S-o-b: Someone
>
>     Changelog post scriptum
>
>     S-o-b: Me
>
> provided that the update only marginally changes the patch or can be
> clearly distinguished from the formerly signed off parts.  Of course if
> I get sign-offs etc. on the final version of the patch

In that case, for the version with module params to enable debugging:

Signed-off-by: Jarod Wilson <jwilson@redhat.com>


-- 
Jarod Wilson
jwilson@redhat.com



