Date: Fri, 14 Dec 2012 13:31:28 +0100
From: "Ralf Moder" <muadib1968@kabelmail.de>
Message-ID: <e89e21ae537c4999a5d668045aaf994b@kabelmail.de>
Subject: function call fw_iso_resource_mange(..) (core-iso.c) does not return
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----CB05A23E0AB34EF3ADADE2260651B09F"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

------CB05A23E0AB34EF3ADADE2260651B09F
Content-type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

Actual kernel version: 3.4.10=20

Test setting: 9 devices on the firewirebus, simultaneously powered=20

Hi,=20

on boot up of these 9 devices, every device want to alloc firewire-bandwidt=
h (in an own written kernel module) using function call fw_iso_resource_man=
age(..) (from core-iso.c). =A0In my case this function call never returns s=
ometimes. For debugging reason I built-in some printk and it seems that the=
 =93wait_for_completion=94-call is the problem. This call never returns in =
case of failure. A bus reset at a bad moment was my first suspicion but a f=
irespy trace from all lock requests looks good. For every lock request ther=
e is also a lock response.=20

Has anyone an idea, what it could be?=20

Best wishes Ralf=

------CB05A23E0AB34EF3ADADE2260651B09F
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="Windows-1252"

<div style=3D"margin: 5px;padding:0;font-family: Arial; font-size: 13px;"><=
p>Actual kernel version: 3.4.10</p>
<p><span>Test setting: 9 devices on the firewirebus, simultaneously powered=
</span></p>
<p><span>&nbsp;</span></p>
<p>Hi,</p>
<p><span>on boot up of these 9 devices, every device want to alloc firewire=
-bandwidth (in an own written kernel module) using function call fw_iso_res=
ource_manage(..) (from core-iso.c). &nbsp;In my case this function call nev=
er returns sometimes. For debugging reason I built-in some printk and it se=
ems that the &ldquo;wait_for_completion&rdquo;-call is the problem. This ca=
ll never returns in case of failure. A bus reset at a bad moment was my fir=
st suspicion but a firespy trace from all lock requests looks good. For eve=
ry lock request there is also a lock response.</span></p>
<p><span>Has anyone an idea, what it could be?</span></p>
<p>Best wishes</p>
<span style=3D"font-family: calibri, sans-serif; font-size: 15px;">Ralf</sp=
an></div>=

------CB05A23E0AB34EF3ADADE2260651B09F--




