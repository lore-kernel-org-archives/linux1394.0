Subject: Re: coriander 0.32 compilation error
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <200305211658.26900.michael.born@stud.uni-hannover.de>
References: <200305211658.26900.michael.born@stud.uni-hannover.de>
Message-Id: <1053708101.413.38.camel@hobbes>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 23 09:39:09 2003
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Michael Born <michael.born@stud.uni-hannover.de>
Cc: Linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Hi Michael,

I switched from the autogen.sh script to the configure script for
configuring coriander. It should work better but I receive lots of
reports like this. I guess I'll have to switch back to the autogen.sh
method. In the meantime you can download the CVS of coriander: this
still uses the good-ol'-autogen.sh=20

Damien

On Wed, 2003-05-21 at 16:58, Michael Born wrote:
> Hi list members.
>=20
> I have problems compiling coriander 0.32 on my Suse8.0 / kernel 2.4.20 /=
=20
> libraw1394 0.9.0 / libdc1394 0.9.1 system.
>=20
> ./configure looks for gnomeConf.sh at /usr/local/lib  - how can I change =
this=20
> location? I solved this by just copying /opt/gnome/lib/gnomeConf.sh to=20
> /usr/local/lib
> ./configure --with-gnome=3D/opt/gnome  did not help.
>=20
> If I run "make install" now I get the following errormessage:
>=20
> fordprefect:~/coriander-0.32 # make install
> Making install in macros
> make[1]: Wechsel in das Verzeichnis Verzeichnis =BB/root/coriander-0.32/m=
acros=AB
> make[2]: Wechsel in das Verzeichnis Verzeichnis =BB/root/coriander-0.32/m=
acros=AB
> make[2]: F=FCr das Target =BBinstall-exec-am=AB gibt es nichts zu tun.
> /bin/sh ../mkinstalldirs
> make[2]: Verlassen des Verzeichnisses Verzeichnis=20
> =BB/root/coriander-0.32/macros=AB
> make[1]: Verlassen des Verzeichnisses Verzeichnis=20
> =BB/root/coriander-0.32/macros=AB
> Making install in src
> make[1]: Wechsel in das Verzeichnis Verzeichnis =BB/root/coriander-0.32/s=
rc=AB
> source=3D'main.c' object=3D'main.o' libtool=3Dno \
> depfile=3D'.deps/main.Po' tmpdepfile=3D'.deps/main.TPo' \
> depmode=3Dnone /bin/sh ../depcomp \
> gcc -DHAVE_CONFIG_H -I. -I. -I.. -I../intl -I/opt/gnome/include/gnome-1.0=
=20
> -DNEED_GNOMESUPPORT_H -I/opt/gnome/lib/gnome-libs/include=20
> -I/usr/include/gtk-1.2 -I/usr/include/glib-1.2 -I/usr/lib/glib/include=20
> -I/usr/X11R6/include -I/usr/include/SDL -D_REENTRANT=20=20=20
> -I/usr/include/gnome-xml  -I/usr/include/gtk-1.2 -I/usr/include/glib-1.2=
=20
> -I/usr/lib/glib/include -I/usr/X11R6/include  -g -O2 -Wall -Wunused  -c `=
test=20
> -f main.c || echo './'`main.c
> ../depcomp: ../depcomp: Datei oder Verzeichnis nicht gefunden
> make[1]: *** [main.o] Fehler 127
> make[1]: Verlassen des Verzeichnisses Verzeichnis =BB/root/coriander-0.32=
/src=AB
> make: *** [install-recursive] Fehler 1
> -------
>=20
> What is this ../depcomp that is not found?
>=20
> Please help
> Best regards
> Michael
>=20
>=20
>=20
>=20
> -------------------------------------------------------
> This SF.net email is sponsored by: ObjectStore.
> If flattening out C++ or Java code to make your application fit in a
> relational database is painful, don't do it! Check out ObjectStore.
> Now part of Progress Software. http://www.objectstore.net/sourceforge
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>=20
>=20
--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html




