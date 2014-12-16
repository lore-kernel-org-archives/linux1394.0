MIME-Version: 1.0
Date: Tue, 16 Dec 2014 18:22:34 +0200
Message-ID: <CAG-GW+frAosO9BFU+3YK_X+hKPFX=Q9TstiAg1zt4z9v30CUNg@mail.gmail.com>
Subject: Firewire IOCTL's
From: Ivan de Meillon <idemeillon@gmail.com>
Content-Type: multipart/alternative; boundary=001a11c157f248422d050a57c4cf
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--001a11c157f248422d050a57c4cf
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Stefan

Hope you can direct me quickly..

Where is the handler located to handle the IOCTL
*RAW1394_IOC_ISO_XMIT_PACKETS*

 in the /dev/raw1394 device?


the function  *ieee1394_iso_xmit_write**(=E2=80=A6)* performs a IOCTL to the
device, and i want to debug and determin if the Firewire driver receives
the correct data.


Reason being, i can send a audio stream over firewire but the audio data
are being overriden / partially copied to/from the Firewire buffers.


Im using V2.1.0 Firewire driver, on a linux kernel 3.8, on and fun to play
with intel Xscale435.

coherent DMA is enabled in the kernel.


Do you have any suggestions?


Kind Regards

Ivan

--001a11c157f248422d050a57c4cf
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"

<div dir=3D"ltr">Hi Stefan<div><br></div><div>Hope you can direct me quickl=
y..</div><div><br></div><div>Where is the handler located to handle the IOC=
TL=C2=A0<u><span style=3D"font-size:10pt;font-family:&#39;Courier New&#39;;=
color:black;background:silver">RAW1394_IOC_ISO_XMIT_PACKETS</span></u></div=
><div><p class=3D"MsoNormal">=C2=A0in the /dev/raw1394 device?</p><p class=
=3D"MsoNormal"><br></p><p class=3D"MsoNormal">the function=C2=A0<u><span st=
yle=3D"font-size:10pt;font-family:&#39;Courier New&#39;;color:black">=C2=A0=
</span></u><b><span style=3D"font-size:10pt;font-family:&#39;Courier New&#3=
9;;color:black;background:silver">ieee1394_iso_xmit_write</span></b><span s=
tyle=3D"font-size:10pt;font-family:&#39;Courier New&#39;;color:black"><b>(=
=E2=80=A6)</b>=C2=A0performs a IOCTL to the device, and i want to debug and=
 determin if the Firewire driver receives the correct data.</span></p><p cl=
ass=3D"MsoNormal"><span style=3D"font-size:10pt;font-family:&#39;Courier Ne=
w&#39;;color:black"><br></span></p><p class=3D"MsoNormal"><span style=3D"fo=
nt-size:10pt;font-family:&#39;Courier New&#39;;color:black">Reason being, i=
 can send a audio stream over firewire but the audio data are being overrid=
en / partially copied to/from the Firewire buffers.</span></p><p class=3D"M=
soNormal"><br></p><p class=3D"MsoNormal">Im using V2.1.0 Firewire driver, o=
n a linux kernel 3.8, on and fun to play with intel Xscale435.<br></p><p cl=
ass=3D"MsoNormal">coherent DMA is enabled in the kernel.</p><p class=3D"Mso=
Normal"><br></p><p class=3D"MsoNormal">Do you have any suggestions?</p><p c=
lass=3D"MsoNormal"><br></p><p class=3D"MsoNormal">Kind Regards</p><p class=
=3D"MsoNormal">Ivan</p></div></div>

--001a11c157f248422d050a57c4cf--



