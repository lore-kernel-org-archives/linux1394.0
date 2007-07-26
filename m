From: Andreas Messer <andreas.messer@stud-mail.uni-wuerzburg.de>
Subject: [SOLVED] Re: firewire: mass-storage i/o-problems
Date: Thu, 26 Jul 2007 21:23:17 +0200
References: <200707222332.12270.andreas.messer@stud-mail.uni-wuerzburg.de>
	<46A4E021.50300@s5r6.in-berlin.de>
	<200707232000.49835.andreas.messer@stud-mail.uni-wuerzburg.de>
In-Reply-To: <200707232000.49835.andreas.messer@stud-mail.uni-wuerzburg.de>
MIME-Version: 1.0
Message-Id: <200707262123.18347.andreas.messer@stud-mail.uni-wuerzburg.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Am Montag 23 Juli 2007 20:00 schrieb Andreas Messer:
> Stefan Richter wrote:
> > Andreas Messer wrote:
> > > Hmm now also the old fw driver don't likes the harddisc anymore:
> >
> > Sometimes after a messed-up session it helps to power-cycle the disk,
>
> Tried that several times. didn't help. But don't waste your time with tha=
t.
> I googled and found out, that the harddisc enclosure uses a Prolific
> PL-3507 Chipset, a very buggy one.
>
> With my cdrom i only have problems, when i first plug in the fw-cable and
> then switch on the enclosures power supply. It worked nice with the new fw
> driver. I burned a DVD without any problems. Here the chipset says it is
> from LSI.

Today the second firewire hdd enclosure arrived. It is exactly the same=20
chipset an the same samsung hdd so i was able to do somw tests. And Surpris=
e!=20
Everything ist working fine (using new fw stack). I did some kind of stress=
=20
test over a period of 4 hours. I did't get any errors. CPU Load while writi=
ng=20
was 8%, while reading 4 %. It seems the first enclosure is defect, i'll=20
replace it next week. Here some output of hdparm, dd: (The filesystem was=20
vfat, so maximum filesize is 4GB)

proton:/# hdparm -tT /dev/sdb

/dev/sdb:
 Timing cached reads:   852 MB in  2.00 seconds =3D 425.41 MB/sec
 Timing buffered disk reads:  100 MB in  3.04 seconds =3D  32.88 MB/sec
[Festplatte] dd if=3D/dev/zero of=3Dtest.datei bs=3D1M count=3D1000
1000+0 Datens=C3=A4tze ein
1000+0 Datens=C3=A4tze aus
1048576000 Bytes (1,0 GB) kopiert, 37,3416 Sekunden, 28,1 MB/s
[Festplatte] dd if=3D/dev/zero of=3Dtest.datei bs=3D1M count=3D100000
Die maximale Dateigr=C3=B6=C3=9Fe ist =C3=BCberschritten
[Festplatte] dd if=3D/dev/zero of=3Dtest.datei bs=3D1M count=3D10000
Die maximale Dateigr=C3=B6=C3=9Fe ist =C3=BCberschritten
[Festplatte] dd if=3D/dev/zero of=3Dtest.datei bs=3D1M count=3D4000
4000+0 Datens=C3=A4tze ein
4000+0 Datens=C3=A4tze aus
4194304000 Bytes (4,2 GB) kopiert, 161,232 Sekunden, 26,0 MB/s

[Festplatte] for I in `seq 1 70`; do dd if=3D/dev/zero of=3D$I bs=3D1M=20
count=3D4000;done 4000+0 Datens=C3=A4tze ein
4000+0 Datens=C3=A4tze aus
4194304000 Bytes (4,2 GB) kopiert, 161,439 Sekunden, 26,0 MB/s
4000+0 Datens=C3=A4tze ein
4000+0 Datens=C3=A4tze aus
4194304000 Bytes (4,2 GB) kopiert, 162,686 Sekunden, 25,8 MB/s
...... total of 207 GB writen

[Festplatte] for I in *; do dd of=3D/dev/null if=3D$I bs=3D1M count=3D4000;=
done
4000+0 Datens=C3=A4tze ein
4000+0 Datens=C3=A4tze aus
4194304000 Bytes (4,2 GB) kopiert, 115,458 Sekunden, 36,3 MB/s
4000+0 Datens=C3=A4tze ein
4000+0 Datens=C3=A4tze aus
4194304000 Bytes (4,2 GB) kopiert, 106,858 Sekunden, 39,3 MB/s
4000+0 Datens=C3=A4tze ein
4000+0 Datens=C3=A4tze aus
4194304000 Bytes (4,2 GB) kopiert, 106,876 Sekunden, 39,2 MB/s
.....

I think its pretty fast? Ok ,thank you for your nice "support".=20

greetings
Andreas
--=20
gnuPG keyid: 8C2BAF51
fingerprint: 28EE 8438 E688 D992 3661 C753 90B3 BAAA 8C2B AF51



