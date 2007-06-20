Date: Thu, 21 Jun 2007 00:40:06 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] Only set client->iso_context if allocation was successful.
In-Reply-To: <1182376087695-git-send-email-krh@redhat.com>
Message-ID: <tkrat.abd27b2f8760b85c@s5r6.in-berlin.de>
References: <1182376087695-git-send-email-krh@redhat.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=iso-8859-1; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian H=F8gsberg wrote:
> This patch fixes an OOPS on cdev release for an fd where iso context
> creation failed.

Thanks, sits in the for-linus branch now.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D -=3D=3D- =3D-=3D-=3D
http://arcgraph.de/sr/




