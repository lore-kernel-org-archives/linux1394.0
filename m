Message-ID: <405964B3.6080504@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: autoconf macros checking for libraw1394
References: <40578450.6030909@ict.tuwien.ac.at> <4058E645.7080607@bitplanet.net>
In-Reply-To: <4058E645.7080607@bitplanet.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 18 01:00:01 2004
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Kristian H=F8gsberg wrote:
> Manfred Weihs wrote:
>> Obviously there are two ways intended (which both will not work as=20
>> they should):
>> 1) AC_LIB_RAW1394(0.10.0)
>> 2) PKG_CHECK_MODULES(LIBRAW1394, libraw1394 >=3D 0.10.0)
>>
>> I am wondering, why we are providing two ways for almost the same=20
>> purpose. Perhaps we should remove one of them.
>=20
>=20
> Sure, that would be nice.  I added the pkg-config file, but didn't=20
> remove the m4 macros to maintain backwards-compatibility.  You have to=20
> use the m4 macros if you want to check for e.g. >=3D 0.6.0, since that=20
> version didn't have the pkg-config file.

In fact I am wondering, what is the purpose of pkg-config. Since we=20
already have the m4 macro, I do not see an additional benefit of=20
pkg-config. Therefore if we remove one of both, I would rather remove=20
pkg-config, because the m4 macro works for more versions of libraw1394.

>> 2) We should also fix the libraw1394 macro to correctly detect=20
>> installed versions of libraw1394 0.10.0 and 0.10.1 as the correct=20
>> versions. To achieve this, we probably will have to add checks for=20
>> functions which were added in these versions.
>=20
>=20
> But if you make a dist tarball from a system with libraw1394-0.10.0, the=
=20
> configure script in that release would still report 0.10.0 and 0.10.1 as=
=20
> 1.0.0... of course you could just avoid that.

Well, I was thinking of modifying the m4 macro AC_LIB_RAW1394 to=20
something like this (I use C pseudo code, because I am not too much used=20
to m4):

AC_LIB_RAW1394(MINIMUMVERSION ,ACTION_IF_FOUND, ACTION_IF_NOT_FOUND) {
   if (AC_CHECK_LIB(raw1394, raw1394_get_libversion, ...) {
     /* libraw1394 has raw1394_get_libversion, so we can use it
        for the check */
        AC_LIB_RAW1394_RUNTEST([$1],...);
        ...
   } else {
     /* raw1394_get_libversion does not exist, so we either have
        0.10.0 or very old (< 0.9).
        check for 0.10.0 ... */
     if (AC_CHECK_LIB(raw1394, raw1394_phy_packet_write, ...) {
        /* we have libraw1394 0.10.0 */
        if (MINIMUMVERSION <=3D 0.10.0)
          ACTION_IF_FOUND();
        else
          ACTION_IF_NOT_FOUND();
     } else {
        /* we have libraw1394 < 0.9 */
        ACTION_IF_NOT_FOUND();
     }
   }
}


And the test program compiled by AC_LIB_RAW1394_RUNTEST (starting at=20
line 83 in libraw1394.m4) should be modified like this:


dnl This program compares two version strings and returns with code 0 if
dnl req_ver <=3D lib_ver, returns 1 otherwise.
dnl
dnl "1.23" < "1.23.1"   (missing fields assumed zero)
dnl "1.23pre" <> "1.23" (undefined, do not use text as version)
dnl "1.21" > "1.3"      (no implicit delimiters)
AC_TRY_RUN([
#include <stdlib.h>
#include <string.h>
#include <libraw1394/raw1394.h>

int main()
{
         char *req_ver, *lib_ver;
         unsigned int req_i, lib_i;

         req_ver =3D "$1";
         lib_ver =3D raw1394_get_libversion();
         if (!strcmp(lib_ver, "1.0.0") {
                 lib_ver =3D "0.10.1";
         }

         while (1) {
                 req_i =3D strtoul(req_ver, &req_ver, 10);
                 lib_i =3D strtoul(lib_ver, &lib_ver, 10);

                 if (req_i > lib_i) exit(1);
                 if (req_i < lib_i) exit(0);

                 if (*req_ver !=3D '.' || *lib_ver !=3D '.') exit(0);

                 req_ver++;
                 lib_ver++;
         }
}

Manfred




