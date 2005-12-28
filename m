Message-ID: <362bb3ce0512282203p4fa24aceo7f1fc31bd962e113@mail.gmail.com>
From: Jared Jennings <jjenning@gmail.com>
Subject: autogen.sh parses pkg-config version improperly
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 28 22:04:01 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Should I make a ticket? Do you folks do that sort of thing?

Transcript:
jaredj@tunesmith:~/src/libiec61883_trunk$ ./autogen.sh

You must have pkg-config 0.7.0 or greater to bootstrap libiec61883.
I got mine from ftp://ftp.gtk.org/pub/gtk/v1.3/dependencies/
jaredj@tunesmith:~/src/libiec61883_trunk$ pkgconfig --version
bash: pkgconfig: command not found
jaredj@tunesmith:~/src/libiec61883_trunk$ ./autogen.sh

You must have pkg-config 0.7.0 or greater to bootstrap libiec61883.
I got mine from ftp://ftp.gtk.org/pub/gtk/v1.3/dependencies/
jaredj@tunesmith:~/src/libiec61883_trunk$ pkg-config --version
0.20
jaredj@tunesmith:~/src/libiec61883_trunk$ sh -x ./autogen.sh 2>&1 |
grep pkg | grep minor
+ pkgconfig_minor=3D2
jaredj@tunesmith:~/src/libiec61883_trunk$ grep pkgconfig_minor=3D autogen.=
sh
pkgconfig_minor=3D`pkg-config --version | sed
's/\([0-9]*\).\([0-9]*\).\([0-9]*\)/\2/'`
jaredj@tunesmith:~/src/libiec61883_trunk$



Problem:
the regex uses '.' to match dots, but '.' matches anything, in this
case the 0 in 20.

Is there a reason that the version number parsing for autoconf,
automake and pkg-config is done with sed regexes while the version
number parsing for libtool is done rather more simply with cut?

You could e.g.
pkgconfig_minor=3D`pkg-config --version | cut -d. -f2`

In fact here's a diff:





--- autogen.sh  (revision 67)
+++ autogen.sh  (working copy)
@@ -95,8 +95,8 @@
        pkgconfig_version_msg
 }

-pkgconfig_major=3D`pkg-config --version | sed
's/\([0-9]*\).\([0-9]*\).\([0-9]*\)/\1/'`
-pkgconfig_minor=3D`pkg-config --version | sed
's/\([0-9]*\).\([0-9]*\).\([0-9]*\)/\2/'`
+pkgconfig_major=3D`pkg-config --version | cut -d. -f1`
+pkgconfig_minor=3D`pkg-config --version | cut -d. -f2`

 if [ $pkgconfig_major -lt 1 ]; then
        if [ $pkgconfig_minor -lt 7 ]; then



