content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: DVHS recording with 1394 tuner
Message-ID: <4733EC63A1B1D74A9E5034CC5D2A51F660B8C2@korreo.ikerlan.es>
From: "Bilbao Josu" <JBilbao@ikerlan.es>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 19 09:40:01 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Curran, Dominic" <dcurran@ti.com>, linux1394-devel@lists.sourceforge.net

Has anyone used DVHS to record the transport stream??

I only can obtain some megas, but after some seconds it=20
appears a blue screen that restart my PC.=20
I remember having this problem with the VLC viewer too, and=20
i couldn't repair it!!

I am using the driver for the PANASONIC AV/C DVHS.

Thanks


-----Mensaje original-----
De: Curran, Dominic [mailto:dcurran@ti.com]
Enviado el: martes, 19 de octubre de 2004 18:05
Para: Bilbao Josu; linux1394-devel@lists.sourceforge.net
Asunto: RE: 1394 AV/C Tuner 1394 channel



As a controller you tell the device (in this case a tuner) which channel
to o/p iso on.

You do this by doing an async lock transaction on the devices Output
Plug Control register (oPCR).=20

These registers start at 0xFFFF F000 0904 in their address space.

All this is documented in IEC 61883-1.

While most camcorders do start spewing iso on the bus by default
(whether they have been asked to or not), the channel they use (63) can
be changed using their oPCR's.

In Linux their should be a library (libiec61883) that makes this easier
for you to use, although I've not used it...can anyone else comment on
the API ?

HTH=20
dom


-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net] On Behalf Of Bilbao
Josu
Sent: Tuesday, October 19, 2004 3:56 AM
To: linux1394-devel@lists.sourceforge.net
Subject: 1394 AV/C Tuner 1394 channel



Does anyone know which is the 1394 channel (from 0-63) used by the tuner
to send the data to the PC?

For example the 63 is used by the camcorder...but wich is the one used
by the tuner?


-------------------------------------------------------
This SF.net email is sponsored by: IT Product Guide on ITManagersJournal
Use IT products in your business? Tell us what you think of them. Give
us Your Opinions, Get Free ThinkGeek Gift Certificates! Click to find
out more http://productguide.itmanagersjournal.com/guidepromo.tmpl
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel



