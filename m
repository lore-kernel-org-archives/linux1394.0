MIME-Version: 1.0
In-Reply-To: <CAH0rMsvq-dA_sDO73g6jLbfHjvRCeLxeLTB6=BvQhC-v+n8DOA@mail.gmail.com>
References: <CAH0rMsvq-dA_sDO73g6jLbfHjvRCeLxeLTB6=BvQhC-v+n8DOA@mail.gmail.com>
Date: Wed, 26 Oct 2011 23:42:13 +0900
Message-ID: <CAEwokKHYeAxmZOr1LRaJ-4H652fb5uXUQiC5ZiTDu0T3x9NAcQ@mail.gmail.com>
Subject: Re: jujuutils-0.1 fails to compile
From: timecop <timecop@gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> Wanted to give this package a try to see if I can diagnose some
> problems with Juju. However, I can't get it to compile. It fails with
> the following:

> make[1]: *** No rule to make target `crpp', needed by `all-am'. =A0Stop.
> make[1]: *** Waiting for unfinished jobs....

Have you considered  that in all the glory of opensauce, the package
is probably NOT designed to be compiled in tricky ways like launching
200 gcc processes at once?

tl;dr version: try using one core to build it, it won't be that much
of an improvement on a "athlonXP" anyway.



