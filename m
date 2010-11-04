Message-ID: <4CD26AE4.5050006@s5r6.in-berlin.de>
Date: Thu, 04 Nov 2010 09:12:20 +0100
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
> Signed-off-by: Cristian Rodr=EDguez <cristian.rodriguez@opensuse.org>

What improvements did you measure?

> --- a/src/Makefile.am
> +++ b/src/Makefile.am
> @@ -4,9 +4,9 @@ lib_LTLIBRARIES =3D libiec61883.la
>  INCLUDES =3D					\
>  	@LIBRAW1394_CFLAGS@
>=20=20
> -libiec61883_la_LDFLAGS =3D					\
> -	@LIBRAW1394_LIBS@					\
> -	-version-info @lt_current@:@lt_revision@:@lt_age@
> +libiec61883_la_LDFLAGS =3D -version-info @lt_current@:@lt_revision@:@lt_=
age@
> +
> +libiec61883_la_LIBADD =3D @LIBRAW1394_LIBS@
>=20=20
>  libiec61883_la_SOURCES =3D \
>  	cip.c \

Does this hunk belong to visibility support?

> --- a/src/iec61883-private.h
> +++ b/src/iec61883-private.h
> @@ -414,6 +414,7 @@ struct iec61883_iPCR {
>   * This function handles bus to host endian conversion. It returns 0 for=
=20
>   * suceess or -1 for error (errno available).
>   **/
> +IEC61883_API
>  int
>  iec61883_plug_get(raw1394handle_t h, nodeid_t n, nodeaddr_t a, quadlet_t=
 *value);
>=20=20
> @@ -430,6 +431,7 @@ iec61883_plug_get(raw1394handle_t h, nodeid_t n, node=
addr_t a, quadlet_t *value)
>   * This function handles host to bus endian conversion. It returns 0 for=
 success
>   * or -1 for error (errno available).
>   **/
> +IEC61883_API
>  int
>  iec61883_plug_set(raw1394handle_t h, nodeid_t n, nodeaddr_t a, quadlet_t=
 value);
>=20=20

Why would you want these two private functions to be visible?

> --- a/src/iec61883.h
> +++ b/src/iec61883.h
...
> @@ -111,6 +117,8 @@ typedef int
>   * Returns:=20
>   * A pointer to an iec61883_amdtp object upon success or NULL on failure.
>   **/
> +
> +IEC61883_API
>  iec61883_amdtp_t
>  iec61883_amdtp_xmit_init(raw1394handle_t handle,
>  		int rate, int format, int sample_format, int mode, int dimension,

Why all the extra blank lines?
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- =3D-=3D=3D --=3D--
http://arcgraph.de/sr/



