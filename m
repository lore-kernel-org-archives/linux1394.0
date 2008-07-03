Message-ID: <486CEE4A.2080005@redhat.com>
Date: Thu, 03 Jul 2008 11:20:42 -0400
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: first shot at unified libraw1394
References: <27dd34e60804232356v34f6f708g93b3a959b43be245@mail.gmail.com>	
	<200804290056.03952.jwilson@redhat.com>	
	<200804292120.02173.jwilson@redhat.com>
	<48571A61.2060108@redhat.com>
	<27dd34e60807022020s797759aav5e323387ab07d9d@mail.gmail.com>
In-Reply-To: <27dd34e60807022020s797759aav5e323387ab07d9d@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Dan Dennedy wrote:
| On Mon, Jun 16, 2008 at 6:58 PM, Jarod Wilson <jwilson@redhat.com> wrote:
|> In related news... Someone opened a bugzilla involving kino crashes,
which
|> they say are traced to misc juju libraw1394 ioctls being fired off with
|> partially uninitialized data. I haven't done much beyond glance at the
|> patch, but figured it was worth bouncing up here ASAP.
|>
|> https://bugzilla.redhat.com/show_bug.cgi?id=451727
|>
|> Patch is attached to the bug and to this mail. Its against the Fedora
|> libraw1394 1.3.0 + juju patches, not against Dan's unified git tree
though.
|> Yell at me, and I can probably spit out a git diff tomorrow...
|
| I wanted to merge this patch. Do you want to do this through git or is
| that too much trouble at this time and you want me to merge the patch
| from the bugzilla report?

I had a rebased git diff around here somewhere that I thought I'd
posted... Here it is in Fedora's package cvs:

http://cvs.fedoraproject.org/viewcvs/rpms/libraw1394/devel/
	libraw1394-memset-and-patch-up-leaks-git.patch

The same directory contains Stefan's 'restore raw1394_read_cycle_timer'
patch too, dunno if that was already merged or not. It was the missing
piece to get FFADO building against juju (just starting to poke at
firewire audio a little bit).

(I'd attach proper diffs and all that, but I'm not at my usual
workstation and supposed to be running out the door in about 10 minutes
on vacation... :)

- --
Jarod Wilson
jwilson@redhat.com
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (Darwin)

iD8DBQFIbO5JtO+bni+75QMRAlmuAKCC2VVm3BkbqWifFGhmiNaFn7weMQCePPR1
TbKtep83RmG72ZhnJFpe1Vc=
=sBre
-----END PGP SIGNATURE-----



