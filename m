Content-Class: urn:content-classes:message
MIME-Version: 1.0
Subject: SBP2 endpoint emulation
Message-ID: <5586DDC4D6DEF04CA34515FCDA8B718C4B8461@ntexchange.fillfactory.com>
From: "Pieter Willems" <Pieter.Willems@FillFactory.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov 20 00:29:04 2003
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

I am trying to compile the sbp2 emulation sources that I downloaded from
the oss.oracle.com site, but I haven't been able to do so untill now. I
am running a suse 8.2 and have libraw 0.10 installed. The ./configure
succeeds without mwarning but when I try to compile the endpoint sources
I get the following:

...

Making all in src
make[2]: Entering directory `/root/endpoint-0.1.0/src'
gcc  -g -O2 -Wall   -o endpoint  app.o cleanup.o main.o manager.o
process.o=20
.o wire.o worker.o ../libsbp2/libsbp2.a ../librbc/librbc.a
../libjconfig/lib
fig.a -lglib-2.0   -lraw1394=20
../libsbp2/libsbp2.a(sbp2manager.o)(.text+0x77): In function
`sbp2_manager_n
/root/endpoint-0.1.0/libsbp2/sbp2manager.c:150: undefined reference to
`raw1
arm_register'
../libsbp2/libsbp2.a(sbp2worker.o)(.text+0x72): In function
`sbp2_worker_new
/root/endpoint-0.1.0/libsbp2/sbp2worker.c:181: undefined reference to
`raw13
rm_register'
../libsbp2/libsbp2.a(sbp2worker.o)(.text+0xb0):/root/endpoint-0.1.0/libs
bp2/
worker.c:194: undefined reference to `raw1394_arm_register'
../libsbp2/libsbp2.a(sbp2worker.o)(.text+0xee):/root/endpoint-0.1.0/libs
bp2/
worker.c:207: undefined reference to `raw1394_arm_register'
../libsbp2/libsbp2.a(sbp2worker.o)(.text+0x12c):/root/endpoint-0.1.0/lib
sbp2
2worker.c:220: undefined reference to `raw1394_arm_register'
../libsbp2/libsbp2.a(sbp2worker.o)(.text+0x16a):/root/endpoint-0.1.0/lib
sbp2
2worker.c:233: more undefined references to `raw1394_arm_register'
follow
../libsbp2/libsbp2.a(sbp2configrom.o)(.text+0x35): In function
`sbp2_setup_c
g_rom':
/root/endpoint-0.1.0/libsbp2/sbp2configrom.c:49: undefined reference to
`raw
_get_config_rom'
../libsbp2/libsbp2.a(sbp2configrom.o)(.text+0x162):/root/endpoint-0.1.0/
libs
sbp2configrom.c:81: undefined reference to `raw1394_update_config_rom'
collect2: ld returned 1 exit status
make[2]: *** [endpoint] Error 1
make[2]: Leaving directory `/root/endpoint-0.1.0/src'
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory `/root/endpoint-0.1.0'
make: *** [all] Error 2

...

Anybody any ideas?

Thanks already!

Pieter Willems



