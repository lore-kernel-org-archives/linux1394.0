MIME-Version: 1.0
Date: Wed, 22 May 2013 11:35:10 +0200
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: Re: function call =?UTF-8?Q?fw=5Fiso=5Fresource=5Fmange=28=2E=2E?=
	=?UTF-8?Q?=29=20=28core-iso=2Ec=29=20does=20not=20return?=
In-Reply-To: <519C8EEA.4090307@mail.de>
References: <8ac7ca3200325ddf85ba57aa6d000f70@gatzka.org>
	<20130521222817.3626b59d@stein> <519C8EEA.4090307@mail.de>
Message-ID: <e89b8aa2648bb951300c0410f43bbf1d@gatzka.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ralf Moder <ralf.moder@mail.de>
Cc: tj@kernel.org, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net


> Newer  tests  have shown that  an own  workqueue  is sufficient  to
> avoid the  deadlock.With great  probability,
> i  made =E2=80=8B=E2=80=8Ba mistake in  my previous  tests.Maybe  I forgo=
t to  save
> the changed  file  or  to copy the  newly
> compiled  binary  on  the  target.Definitely  I can not  reproduce the
>  deadlock with  an  own  work  queue on our system (kernel 2.4.28
> patched with Xenomai 2.6.1) now.
>=20

I think that's a typo. Its kernel 3.4.28.





