From: Michael Born <michael.born@stud.uni-hannover.de>
Subject: coriander 0.32 compilation error
MIME-Version: 1.0
Message-Id: <200305211658.26900.michael.born@stud.uni-hannover.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 21 07:59:06 2003
Content-Type: text/plain; charset="iso-8859-15"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Hi list members.

I have problems compiling coriander 0.32 on my Suse8.0 / kernel 2.4.20 /=20
libraw1394 0.9.0 / libdc1394 0.9.1 system.

./configure looks for gnomeConf.sh at /usr/local/lib  - how can I change th=
is=20
location? I solved this by just copying /opt/gnome/lib/gnomeConf.sh to=20
/usr/local/lib
./configure --with-gnome=3D/opt/gnome  did not help.

If I run "make install" now I get the following errormessage:

fordprefect:~/coriander-0.32 # make install
Making install in macros
make[1]: Wechsel in das Verzeichnis Verzeichnis =BB/root/coriander-0.32/mac=
ros=AB
make[2]: Wechsel in das Verzeichnis Verzeichnis =BB/root/coriander-0.32/mac=
ros=AB
make[2]: F=FCr das Target =BBinstall-exec-am=AB gibt es nichts zu tun.
/bin/sh ../mkinstalldirs
make[2]: Verlassen des Verzeichnisses Verzeichnis=20
=BB/root/coriander-0.32/macros=AB
make[1]: Verlassen des Verzeichnisses Verzeichnis=20
=BB/root/coriander-0.32/macros=AB
Making install in src
make[1]: Wechsel in das Verzeichnis Verzeichnis =BB/root/coriander-0.32/src=
=AB
source=3D'main.c' object=3D'main.o' libtool=3Dno \
depfile=3D'.deps/main.Po' tmpdepfile=3D'.deps/main.TPo' \
depmode=3Dnone /bin/sh ../depcomp \
gcc -DHAVE_CONFIG_H -I. -I. -I.. -I../intl -I/opt/gnome/include/gnome-1.0=20
-DNEED_GNOMESUPPORT_H -I/opt/gnome/lib/gnome-libs/include=20
-I/usr/include/gtk-1.2 -I/usr/include/glib-1.2 -I/usr/lib/glib/include=20
-I/usr/X11R6/include -I/usr/include/SDL -D_REENTRANT=20=20=20
-I/usr/include/gnome-xml  -I/usr/include/gtk-1.2 -I/usr/include/glib-1.2=20
-I/usr/lib/glib/include -I/usr/X11R6/include  -g -O2 -Wall -Wunused  -c `te=
st=20
-f main.c || echo './'`main.c
../depcomp: ../depcomp: Datei oder Verzeichnis nicht gefunden
make[1]: *** [main.o] Fehler 127
make[1]: Verlassen des Verzeichnisses Verzeichnis =BB/root/coriander-0.32/s=
rc=AB
make: *** [install-recursive] Fehler 1
-------

What is this ../depcomp that is not found?

Please help
Best regards
Michael





