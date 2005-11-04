From: Michael Brade <brade@informatik.uni-muenchen.de>
Subject: Re: sbp2: sbp2util_node_write_no_wait failed
References: <200510241451.27320.brade@informatik.uni-muenchen.de> <200511021915.37351.brade@informatik.uni-muenchen.de> <436BDD12.8070805@s5r6.in-berlin.de>
In-Reply-To: <436BDD12.8070805@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: multipart/signed;
  boundary="nextPart1448956.Jqa5AnXB8r";
  protocol="application/pgp-signature";
  micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200511050136.36245.brade@informatik.uni-muenchen.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov  4 16:35:38 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-user@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

--nextPart1448956.Jqa5AnXB8r
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Friday 04 November 2005 23:13, Stefan Richter wrote:
> Michael Brade wrote:
> > Heh, good news, debugging finished! :-)
>
> Let's say, _nearly_ finished.
Ok, fair enough, however, you didn't tell me yet what to do next...

> There are 64 tlabels, therefore what you have seen is that sbp2 added
> ORBs and rung the doorbell 64 times while the target did not finish
> these 64 small transactions to the doorbell register with a response.
Yep, but what I don't quite understand yet is when exactly it happens. It=20
seems that I can copy one huge file almost without errors, maybe one or two=
,=20
rarely more. But when I write a lot of small files and try to do some readi=
ng=20
inbetween the error happens every 10 seconds or worse. With the odd excepti=
on=20
to the rule.

> > Any idea what to fix?
>
> I am unsure.
>
> Idea 1:
>
> Maybe we could move the initiator's part of the protocol (in particular,
> writes to command block agent register and writes to doorbell register)
> out of atomic context, e.g. into an additional kthread or into a
> workqueue. That would let sbp2 wait for availability of a tlabel.
That sounds about good to me ;-)

> Moreover, as I said in an earlier reply, there are many reports about
> mysterious "aborting sbp2 command" mishaps but only few reports about
> "sbp2util_node_write_no_wait failed" along with command abortions.
Hm, I have no idea about how many "aborting sbp2 command" reports there are=
=20
but I found quite some reports on Google with the sbp2util_node_write_no_wa=
it=20
failed, none of them with a good answer though.

> Therefore, IMO, we should implement changes of such kind only after we
> understood the more common problem better and have an idea how such
> changes may affect it, ideally cure it.
Ok, is there anything I do to help there? I mean, I have a system where the=
=20
error happens with 100% certainty every time, so as a test bed it's quite=20
perfect, eh?

> Idea 2:
>
> [...] It won't improve
> performance relative to what you are seeing now, but it would lower the
> risk of data loss.
Well, as far as I can see I haven't lost any data yet. Do you reckon that=20
could happen or is even likely to happen? Cause then I'd do some backups=20
pretty soon.

> > It doesn't seem justified to lock up for 30 seconds
> > since a new label could be available much earlier. But that's just my
> > guess.
>
> These pauses aren't spent locked-up in sbp2. It is the period that the
> SCSI subsystem waits for completion of a task.
I know... do you think I would put something at risk if I'd lower the timeo=
ut=20
to, say, 5 seconds? 30 seconds is *really* annoying.

Cheers,
--=20
Michael Brade;                 KDE Developer, Student of Computer Science
  |-mail: echo brade !#|tr -d "c oh"|s\e\d 's/e/\@/2;s/$/.org/;s/bra/k/2'
  =B0--web: http://www.kde.org/people/michaelb.html

KDE 3: The Next Generation in Desktop Experience

--nextPart1448956.Jqa5AnXB8r
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDa/6UdK2tAWD5bo0RAgSTAKCdDdqurwhf97095er9oxe0FuLsBQCeKK8P
eYBYJQKOq3giVMCmZ75dyUs=
=k+jo
-----END PGP SIGNATURE-----

--nextPart1448956.Jqa5AnXB8r--



