Date: Thu, 30 Jul 2009 17:52:33 +0200 (CEST)
From: Olivier Cloirec <olivier.cloirec@free.fr>
Message-ID: <649130525.3167471248969153697.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <541076770.3167151248969078267.JavaMail.root@zimbra1-e1.priv.proxad.net>
Subject: nosy with PCILynx (not v2)
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_95032_939298608.1248969153695"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

------=_Part_95032_939298608.1248969153695
Content-Type: multipart/alternative; 
	boundary="----=_Part_95033_639415559.1248969153695"

------=_Part_95033_639415559.1248969153695
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit

Hi all, 

I have just bought an old PCILynx device for using with nosy. 
It's a Solectron brand one with a chipset TSB12LV21APGF (so a TSB12LV21A I think?), not a TSB12LV21B. 
I got some issue with scanning. When I put this card between a host computer (Windows OS) and my firewire camcorder, I can grab a lot of traffic (Read/Write request/response). 
When I replace my cam with a firewire sound device, there are Read resquests but no response. The traffic seems to be blocked and the Windows driver doesn't detect the device. 
I was wondering if this is due to the chipset? Has anyone got success with one of these? 
I give you nosy dump log when the device is powered on (PCILynx is between the sound device and a host computer using an OHCI PCMCIA card). 
Thanks in advance. 

Regards, 
Olivier Cloirec 

------=_Part_95033_639415559.1248969153695
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"

<html><head><style type=3D'text/css'>p { margin: 0; }</style></head><body><=
div style=3D'font-family: Times New Roman; font-size: 12pt; color: #000000'=
>Hi all,<br><br>I have just bought an old PCILynx device for using with nos=
y.<br>It's a Solectron brand one with a chipset TSB12LV21APGF (so a TSB12LV=
21A I think?), not a TSB12LV21B.<br>I got some issue with scanning. When I =
put this card between a host computer (Windows OS) and my firewire camcorde=
r, I can grab a lot of traffic (Read/Write request/response).<br>When I rep=
lace my cam with a firewire sound device, there are Read resquests but no r=
esponse. The traffic seems to be blocked and the Windows driver doesn't det=
ect the device.<br>I was wondering if this is due to the chipset? Has anyon=
e got success with one of these?<br>I give you nosy dump log when the devic=
e is powered on (PCILynx is between the sound device and a host computer us=
ing an OHCI PCMCIA card).<br>Thanks in advance.<br><br>Regards,<br>Olivier =
Cloirec<br></div></body></html>=

------=_Part_95033_639415559.1248969153695--

------=_Part_95032_939298608.1248969153695
Content-Type: application/octet-stream; name=poweron.log
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=poweron.log

  9423  bus reset
  9427  self id: phy_id=00, link active, gap_count=63, speed=S400, irm contender
  9440  self id: phy_id=02, link active, gap_count=63, speed=S400
  9610  dest=0xffc1, tl=0x09, read_quadlet_request, src=0xffc0, offs=0xfffff0000400, no ack
  9758  dest=0xffc2, tl=0x0a, read_quadlet_request, src=0xffc0, offs=0xfffff0000400, ack_pending
209565  dest=0xffc1, tl=0x0b, read_quadlet_request, src=0xffc0, offs=0xfffff0000400, no ack
489834  dest=0xffc1, tl=0x0c, read_quadlet_request, src=0xffc0, offs=0xfffff0000400, no ack
850187  dest=0xffc1, tl=0x0d, read_quadlet_request, src=0xffc0, offs=0xfffff0000400, no ack
290623  dest=0xffc1, tl=0x0e, read_quadlet_request, src=0xffc0, offs=0xfffff0000400, no ack
290861  dest=0xffc1, tl=0x0f, read_quadlet_request, src=0xffc0, offs=0xfffff0000400, no ack
325211  bus reset
325214  self id: phy_id=00, link active, gap_count=63, speed=S400, irm contender
325227  self id: phy_id=02, link active, gap_count=63, speed=S400, initiator
325388  dest=0xffc1, tl=0x10, read_quadlet_request, src=0xffc0, offs=0xfffff0000400, no ack
325538  dest=0xffc2, tl=0x11, read_quadlet_request, src=0xffc0, offs=0xfffff0000400, ack_pending
525003  dest=0xffc1, tl=0x12, read_quadlet_request, src=0xffc0, offs=0xfffff0000400, no ack
805272  dest=0xffc1, tl=0x13, read_quadlet_request, src=0xffc0, offs=0xfffff0000400, no ack
165627  dest=0xffc1, tl=0x14, read_quadlet_request, src=0xffc0, offs=0xfffff0000400, no ack
606061  dest=0xffc1, tl=0x15, read_quadlet_request, src=0xffc0, offs=0xfffff0000400, no ack
606166  dest=0xffc1, tl=0x16, read_quadlet_request, src=0xffc0, offs=0xfffff0000400, no ack
806261  dest=0xffc1, tl=0x17, read_quadlet_request, src=0xffc0, offs=0xfffff0000400, no ack
 86535  dest=0xffc1, tl=0x18, read_quadlet_request, src=0xffc0, offs=0xfffff0000400, no ack
446888  dest=0xffc1, tl=0x19, read_quadlet_request, src=0xffc0, offs=0xfffff0000400, no ack
525017  dest=0xffc2, tl=0x1a, read_quadlet_request, src=0xffc0, offs=0xfffff0000400, ack_pending
887327  dest=0xffc1, tl=0x1b, read_quadlet_request, src=0xffc0, offs=0xfffff0000400, no ack

------=_Part_95032_939298608.1248969153695--



