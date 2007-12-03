Message-ID: <4753968D.3010501@redhat.com>
Date: Mon, 03 Dec 2007 00:39:25 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack), version
	2
References: <47506052.6030400@redhat.com> <47507791.1090107@s5r6.in-berlin.de>
	<4751D533.2070501@s5r6.in-berlin.de> <475367E7.4010607@redhat.com>
In-Reply-To: <475367E7.4010607@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Jarod Wilson wrote:
> Stefan Richter wrote:
>> Stefan Richter wrote:
>>> Looks good at first glance.  I will test it at the weekend and then
>>> probably let it have a spin in the next -mm iteration (due next
>>> Wednesday or so), and if that works out OK, submit to Linus.
>>
>> Before that, we need to resolve the newly introduced problem with OHCI
>> 1.1 dualbuffer reception.
> 
> Gah. Sorry about that, until Thursday, there wasn't any code that would
> have made any difference on 1.1 chipsets, so testing on 'em wasn't even
> on my mind. I see exactly what is happening though --
> find_branch_descriptor is returning d + z - 1 in the dual-buffer case in
> places where it should be returning d, because z = 2, but its not an
> immediate descriptor. I'll whip up a fix shortly.

I've got something together that worked in quick testing where it failed
earlier -- my powerbook g4 (Apple UniNorth onboard OHCI 1.1 controller),
and still works on a 1.0 controller I gave it a quick spin on
(NEC/Orange Micro OrangeLink PCI card). I'm going to give it a
run-through on a wider array of both 1.0 and 1.1 controllers at the
office in the morning before I ship it off though to be certain its
right this time.

(basically, the fix is to also return d from find_branch_descriptor if b
in d's control field is 0x11)

- --
Jarod Wilson
jwilson@redhat.com
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (Darwin)

iD8DBQFHU5aMtO+bni+75QMRAhfFAKDgBzEfpZALEIprpI9KpQ4XtW4AFwCgvnjr
MqZSVAftWLk2Cs+ly+zigpk=
=C/Gx
-----END PGP SIGNATURE-----



