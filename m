From: Dan Dennedy <dan@dennedy.org>
Subject: Re: How to build libraw1394 from source (was Re: new stack)
Date: Sat, 7 Jul 2007 10:36:55 -0700
References: <468F389D.2010406@ai.sri.com> <468F6352.7080908@s5r6.in-berlin.de>
	<468F71C0.8040200@s5r6.in-berlin.de>
In-Reply-To: <468F71C0.8040200@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200707071036.56641.dan@dennedy.org>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kristian =?iso-8859-1?q?H=F8gsberg?= <krh@bitplanet.net>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Kurt Konolige <konolige@ai.sri.com>

On Saturday 07 July 2007 03:58, Stefan Richter wrote:
> I wrote:
> > ^1) git clone git://people.freedesktop.org/~krh/libraw1394
> >     cd libraw1394/
> >     git merge origin/juju
>
> I believe one proceeds with
> $ aclocal
> $ autoconf
> $ automake --add-missing

do 'autoreconf -fi' instead of all of the above.



