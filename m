Message-ID: <27dd34e60807022020s797759aav5e323387ab07d9d@mail.gmail.com>
Date: Wed, 2 Jul 2008 20:20:04 -0700
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: first shot at unified libraw1394
In-Reply-To: <48571A61.2060108@redhat.com>
MIME-Version: 1.0
References: <27dd34e60804232356v34f6f708g93b3a959b43be245@mail.gmail.com>
	<200804290056.03952.jwilson@redhat.com>
	<200804292120.02173.jwilson@redhat.com> <48571A61.2060108@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Jun 16, 2008 at 6:58 PM, Jarod Wilson <jwilson@redhat.com> wrote:
> In related news... Someone opened a bugzilla involving kino crashes, which
> they say are traced to misc juju libraw1394 ioctls being fired off with
> partially uninitialized data. I haven't done much beyond glance at the
> patch, but figured it was worth bouncing up here ASAP.
>
> https://bugzilla.redhat.com/show_bug.cgi?id=451727
>
> Patch is attached to the bug and to this mail. Its against the Fedora
> libraw1394 1.3.0 + juju patches, not against Dan's unified git tree though.
> Yell at me, and I can probably spit out a git diff tomorrow...

I wanted to merge this patch. Do you want to do this through git or is
that too much trouble at this time and you want me to merge the patch
from the bugzilla report?
-- 
+-DRD-+



