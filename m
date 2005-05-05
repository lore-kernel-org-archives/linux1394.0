From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: Zero length packet problem?
Message-ID: <20050505204548.GA31050@conscoop.ottawa.on.ca>
References: <a5536fa205042813333d1c4904@mail.gmail.com>
Mime-Version: 1.0
In-Reply-To: <a5536fa205042813333d1c4904@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  5 13:47:40 2005
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Russel Hill <russh347@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Apr 28, 2005 at 01:33:13PM -0700, Russel Hill wrote:
> Here's the patch without the disclaimer (Corporate CYA can be so embarras=
sing).

cross_bound was changed sometime between the two revisions you
mentioned, and the new version did not take size =3D=3D 0 into account.

Your patch looks good, but unfortunately I haven't been able to test it
due to other problems.  Has anyone else had the chance?

Thanks,
Jody


>=20
> --- linux1394.orig/ohci1394.h   2004-12-08 16:05:57.000000000 -0800
> +++ linux1394/ohci1394.h        2005-04-28 09:23:36.000000000 -0700
> @@ -236,6 +236,9 @@
>=20
>  static inline int cross_bound(unsigned long addr, unsigned int size)
>  {
> +       if (size =3D=3D 0)
> +               return 0;
> +
>         if (size > PAGE_SIZE)
>                 return 1;
>=20
>=20
> -------------------------------------------------------
> SF.Net email is sponsored by: Tell us your software development plans!
> Take this survey and enter to win a one-year sub to SourceForge.net
> Plus IDC's 2005 look-ahead and a copy of this survey
> Click here to start!  http://www.idcswdc.com/cgi-bin/survey?id=105hix
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

--=20



