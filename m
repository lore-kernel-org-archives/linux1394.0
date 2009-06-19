MIME-Version: 1.0
Sender: ddennedy@gmail.com
In-Reply-To: <4A34D635.5010500@gmail.com>
References: <4A34D635.5010500@gmail.com>
Date: Thu, 18 Jun 2009 23:17:58 -0700
Message-ID: <27dd34e60906182317x44d9c20t53500249ae055802@mail.gmail.com>
Subject: Re: [patch libraw1394-2] src/makefile.am expects FW_DIR to be set, 
	but configure only sets it if given --with-fw-dir
From: Dan Dennedy <dan@dennedy.org>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mike Auty <mike.auty@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

heya :)

On Sun, Jun 14, 2009 at 3:51 AM, Mike Auty<mike.auty@gmail.com> wrote:
> Hiya,
>
> Here's a very small patch for the configure system of
> libraw1394-2.0.{0,1,2}. =A0At the moment, if configure is called without
> --with-fw-dir, then FW_DIR doesn't get specified. =A0The Makefile includes
> the line INCLUDES=3D-I$(FW_DIR) and so in the compilation we get a -I not
> followed by anything sensible. =A0That can cause compilation issues in
> certain circumstances (see Gentoo bug 272540), so this patch ensures
> that INCLUDES is only set if --with-fw-dir was specified.
>
> Please let me know if there's any problems with the patch or if I've
> submitted it to the wrong place or in the wrong way. =A0Thanks...
>
> Mike =A05:)
>
> [1] http://bugs.gentoo.org/272540

Amazing how long something little like this can slip through the
cracks. The patch is applied to public git tree now.

--=20
+-DRD-+



