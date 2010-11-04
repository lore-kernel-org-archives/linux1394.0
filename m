Message-ID: <4CD26E4B.4090507@s5r6.in-berlin.de>
Date: Thu, 04 Nov 2010 09:26:51 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Support GCC >=4 Visibility features
References: <1288833667-26403-1-git-send-email-cristian.rodriguez@opensuse.org>
In-Reply-To: <1288833667-26403-1-git-send-email-cristian.rodriguez@opensuse.org>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Cristian_Rodr=EDguez?= <cristian.rodriguez@opensuse.org>
Cc: linux1394-devel@lists.sourceforge.net, dan@dennedy.org

Cristian Rodr=EDguez wrote:
>  src/iec61883.h         |  181 ++++++++++++++++++++++++++++++++++++++++++=
+++++-

What if the (currently) 20 private functions get explicitly declared hidden,
instead of making hidden the default and declaring the > 80 public functions
as visible?
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- =3D-=3D=3D --=3D--
http://arcgraph.de/sr/



