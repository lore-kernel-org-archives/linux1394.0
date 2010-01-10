MIME-Version: 1.0
Sender: ddennedy@gmail.com
In-Reply-To: <tkrat.9ec6d0fac72ac8e1@s5r6.in-berlin.de>
References: <20100109152700.GK3056@sliepen.org>
	<tkrat.9ec6d0fac72ac8e1@s5r6.in-berlin.de>
Date: Sun, 10 Jan 2010 14:49:24 -0800
Message-ID: <27dd34e61001101449s41b3fd33h8623795a939743dd@mail.gmail.com>
Subject: Re: [PATCH libraw1394] Fix "make doc".
From: Dan Dennedy <dan@dennedy.org>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Jan 9, 2010 at 10:34 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> Reported by Guus Sliepen: =A0"make doc" failed due to missing doctype,
> unknown elements, and duplicate element IDs in libraw1394.sgml.
>
> The fix is to declare a recent DTD (matching the one which is used
> in current Linux kernel documentation docbooks) and to make the
> conflicting element IDs unique.
>
> The latter part of the fix is just temporary. =A0In order to avoid the
> conflict when the documentation is updated the next time, also fix the
> kerneldoc comments of the respective API elements: =A0These are typedefs,
> hence kernel-doc needs their comments prepended by "typedef ".
>
> Tested with Gentoo's docbook-xml-dtd 4.5, docbook-xsl-stylesheets
> 1.75.2, docbook-sgml-utils 0.6.14, and openjade 1.3.2-r1.
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Applied.
+-DRD-+



