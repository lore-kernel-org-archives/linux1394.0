Message-ID: <a5536fa205042813333d1c4904@mail.gmail.com>
From: Russel Hill <russh347@gmail.com>
Reply-To: Russel Hill <russh347@gmail.com>
Subject: Re: Zero length packet problem?
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 28 13:35:14 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Here's the patch without the disclaimer (Corporate CYA can be so embarrassi=
ng).

--- linux1394.orig/ohci1394.h   2004-12-08 16:05:57.000000000 -0800
+++ linux1394/ohci1394.h        2005-04-28 09:23:36.000000000 -0700
@@ -236,6 +236,9 @@

 static inline int cross_bound(unsigned long addr, unsigned int size)
 {
+       if (size =3D=3D 0)
+               return 0;
+
        if (size > PAGE_SIZE)
                return 1;



