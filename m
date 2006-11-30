Subject: IEEE1394 error on 2.6.19-rt1 kernel
From: joel silvestre <j.silvestre@wanadoo.fr>
Date: Thu, 30 Nov 2006 21:54:43 +0100
Message-Id: <1164920083.3923.83.camel@zordi>
Mime-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

This happens when plugin or power on a Firewire audio interface. Kernel
is 2.6.19-1-rt1 :
http://people.redhat.com/mingo/realtime-preempt/yum/i686/kernel-rt-2.6.19-1=
.rt1.0001.i686.rpm
runnig on Fedora6

ieee1394: Error parsing configrom for node 0-00:1023
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
doh, someone wants to mess with state set
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[000f1b1000000042]
ieee1394: raw1394: /dev/raw1394 device initialized
audit(1164919351.920:3): avc:  denied  { getattr } for  pid=3D3078
comm=3D"pam_console_app" name=3D"raw1394" dev=3Dtmpfs ino=3D12699
scontext=3Dsystem_u:system_r:pam_console_t:s0-s0:c0.c1023
tcontext=3Dsystem_u:object_r:device_t:s0 tclass=3Dchr_file
audit(1164919351.920:4): avc:  denied  { setattr } for  pid=3D3078
comm=3D"pam_console_app" name=3D"raw1394" dev=3Dtmpfs ino=3D12699
scontext=3Dsystem_u:system_r:pam_console_t:s0-s0:c0.c1023
tcontext=3Dsystem_u:object_r:device_t:s0 tclass=3Dchr_file


jo=EBl




