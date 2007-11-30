Message-ID: <47502CDE.9020704@redhat.com>
Date: Fri, 30 Nov 2007 10:31:42 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com> <4749825E.6070402@s5r6.in-berlin.de>
	<474EE469.2060804@redhat.com> <474F2129.8070900@s5r6.in-berlin.de>
In-Reply-To: <474F2129.8070900@s5r6.in-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enigBC4267750DC87C1DBD88CDF0"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigBC4267750DC87C1DBD88CDF0
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Stefan Richter wrote:
> Jarod Wilson wrote:
>> Just a quick heads up... I wasn't ignoring your feedback, I was
>> nose-down in attempts at a zero-copy ohci 1.0 iso receive
>> implementation.
>=20
> BTW, I hope my criticism didn't come across too harsh.

I'm still very much finding my way here, so I appreciate any and all
feedback, and yours was perfectly valid, didn't come across as harsh at
all. I know well enough what to expect and how to take it from watching
a few other Red Hat kernel folks... ;)

> I would have
> tried to get a better understanding of it at the next possible time
> (i.e. at the weekend) and perhaps tried to come up with improvements...
>> As of about 5 minutes ago, I think I've got it. A bit
>> more testing and clean-up, and a patch will be on its way.
>=20
> ...but that's even better. :-)

Hopefully! I may just toss what I've got out there in a bit if I don't
figure out a solution to what I believe is the last hurdle before the
end of the day/start of the weekend...

>> The bulk of
>> the concerns listed below are gone w/this version, as the ppbc stuff
>> isn't used anymore, and the code in general looks a whole lot more like
>> the dualbuffer code (still using packet-per-buffer). As I'd hoped, the
>> video artifacts, buffer underruns and occasional audio pops I was seeing
>> in the first edition of the patch are no more. The few ohci 1.0 test
>> captures I've done thus far are flawless and indistinguishable from ohci
>> 1.1 captures.
>=20
> Wow, sounds good.

Well, its looking great when things actually happen in the right
order... Everything works perfectly on two different Ti chipset
controllers (ohci 1.1, but forced into using packet-per-buffer).
Everything works *almost* perfectly with the Agere FW323 (ohci 1.0)
chipset in a mac mini (dvgrab regularly reports one dropped frame right
at the start of capture, but the resulting captures look flawless).

Then there are the two boxes I've got with Via chipsets that report as
ohci 1.0. One is the previously mentioned Via EPIA M10k's onboard
controller, a Via VT6307S, the other is the onboard controller on an
nForce3 Shuttle cube model FN85 motherboard, a Via VT6307. Oh fun, these
things seem to have been problematic in the past with the old stack too
(still sifting through threads looking for anything possibly relevant to
what I'm seeing now), and then there's this chipset's ability to
apparently be forced to either ohci 1.0 or 1.1 selectively...

http://kerneltrap.org/mailarchive/linux-kernel/2007/10/16/345042

Anyhow, on these boxes, I'm running into a problem that *looks* like its
an issue of scheduling -- more often than not, all of the queued
descriptors have been processed before I'm able to queue anymore
descriptors, so the context program thinks everything is done (its
processed an INPUT_LAST descriptor w/a zero Z value), while dvgrab is
waiting for more data.

Occasionally, these boxes do successfully capture a few seconds of
flawless video (i.e., dvgrab -d 2 finishes just fine), but more often
than not, dvgrab just stalls. If I ctrl-C dvgrab, it exits cleanly, but
usually reporting only 1 or 2 frames captured. Results on these boxes
are slightly better with test-dv from libiec61883 (it captures more
frames before hanging), but it usually ultimately stalls out in an
identical fashion (the context program finishes before we can queue up
more descriptors).

Also note that both of these Via-chipset-equipped boxes *did*
successfully capture (artifact-laden) video w/o ever exhibiting this
stalling behavior using the first edition ohci 1.0 IR support patch. Ugh.

--=20
Jarod Wilson
jwilson@redhat.com


--------------enigBC4267750DC87C1DBD88CDF0
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)
Comment: Using GnuPG with Fedora - http://enigmail.mozdev.org

iD8DBQFHUCzitO+bni+75QMRAhOZAKCxMbZm/+9KI1HEo/1YzrWTAiA4XgCgyP7E
H8eKc8paWOUVHIvXzfI+vhE=
=2kTQ
-----END PGP SIGNATURE-----

--------------enigBC4267750DC87C1DBD88CDF0--



