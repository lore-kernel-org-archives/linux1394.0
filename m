From: Michael Born <michael.born@stud.uni-hannover.de>
Subject: Re: coriander 0.32 compilation error - solved
References: <200305211658.26900.michael.born@stud.uni-hannover.de>
In-Reply-To: <200305211658.26900.michael.born@stud.uni-hannover.de>
MIME-Version: 1.0
Message-Id: <200305221534.07440.michael.born@stud.uni-hannover.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May 22 06:35:12 2003
Content-Type: text/plain; charset="iso-8859-15"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux 1394 development list <linux1394-devel@lists.sourceforge.net>

I copied depcomp from an cvs version of coriander 0.32 and now it compiles.
It works for my Sony DFW-VL500.
It doesn't work for my Hamamatsu ORCA Firewire camera - it shows no picture=
 -=20
i will put this in a seperate mail to the list.

Greetings=20
Michael

> If I run "make install" now I get the following errormessage:
>
> fordprefect:~/coriander-0.32 # make install
> Making install in macros
> make[1]: Wechsel in das Verzeichnis Verzeichnis
> =BB/root/coriander-0.32/macros=AB make[2]: Wechsel in das Verzeichnis
> Verzeichnis =BB/root/coriander-0.32/macros=AB make[2]: F=FCr das Target
> =BBinstall-exec-am=AB gibt es nichts zu tun.
> /bin/sh ../mkinstalldirs
> make[2]: Verlassen des Verzeichnisses Verzeichnis
> =BB/root/coriander-0.32/macros=AB
> make[1]: Verlassen des Verzeichnisses Verzeichnis
> =BB/root/coriander-0.32/macros=AB
> Making install in src
> make[1]: Wechsel in das Verzeichnis Verzeichnis =BB/root/coriander-0.32/s=
rc=AB
> source=3D'main.c' object=3D'main.o' libtool=3Dno \
> depfile=3D'.deps/main.Po' tmpdepfile=3D'.deps/main.TPo' \
> depmode=3Dnone /bin/sh ../depcomp \
> gcc -DHAVE_CONFIG_H -I. -I. -I.. -I../intl -I/opt/gnome/include/gnome-1.0
> -DNEED_GNOMESUPPORT_H -I/opt/gnome/lib/gnome-libs/include
> -I/usr/include/gtk-1.2 -I/usr/include/glib-1.2 -I/usr/lib/glib/include
> -I/usr/X11R6/include -I/usr/include/SDL -D_REENTRANT
> -I/usr/include/gnome-xml  -I/usr/include/gtk-1.2 -I/usr/include/glib-1.2
> -I/usr/lib/glib/include -I/usr/X11R6/include  -g -O2 -Wall -Wunused  -c
> `test -f main.c || echo './'`main.c
> ../depcomp: ../depcomp: Datei oder Verzeichnis nicht gefunden
> make[1]: *** [main.o] Fehler 127
> make[1]: Verlassen des Verzeichnisses Verzeichnis
> =BB/root/coriander-0.32/src=AB make: *** [install-recursive] Fehler 1
> -------
>
> What is this ../depcomp that is not found?




