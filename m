content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: RE: AV/C Tuner CSROM
Message-ID: <4733EC63A1B1D74A9E5034CC5D2A51F660B31B@korreo.ikerlan.es>
From: "Bilbao Josu" <JBilbao@ikerlan.es>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 18 13:00:05 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dan@dennedy.org
Cc: jrg@monsterbot.com, openh323@openh323.org, linux1394-devel@lists.sourceforge.net

Hi,=20
Do you have any digital AV/C Tuner?

The fact is that I need to read the CSROM of the device!!
For that purpose I have the necessary application, but I don't
have the needed tuner!!
So I would be very grateful if you could answer (if you are interested
on knowing the CSROM information)... I would send you the application
and
the list of the steps you have to proceed (I swear that is very easy!!).
Then, a txt file is created with all the information. And is the one I=20
am looking for.

Thanks for all!!




-----Mensaje original-----
De: dan@dennedy.org [mailto:dan@dennedy.org]
Enviado el: mi=E9rcoles, 13 de octubre de 2004 18:20
Para: Bilbao Josu
CC: jrg@monsterbot.com; openh323@openh323.org;
linux1394-devel@lists.sourceforge.net
Asunto: Re: AV/C Tuner CSROM


> Hi,
>
> I am searching information about the CSROM configuration of
> a Digital AV/C TUNER device. I just want to know the configuration of
> any real tuner or the way I could simulate one
>
> If anyone has used any 1394 AV/C tuner (or just have seen or read
> anything about this),
> please contact me!!!!!!

There has been very little interest on AV/C Tuner round here so far. You
should purchase the spec from 1394 Trade
Association:http://www.1394ta.org/Technology/Specifications/specificatio
ns.htm

There is very little ROM/register-based functionality in AV/C; it is
mostly FCP (Function Control Protocol), which you can think of like an
RPC. FCP API is available in libraw1394.
http://sf.net/projects/libavc1394
implements a higher level API over FCP to make AV/C easier. There is
only
one high level API specific to Tape Recorder/Player class devices
implemented in libavc1394. Nevertheless, it provides a good example how
to
use the core libavc1394 api. With the spec, it should be pretty simple
to
implement functions for Tuner.





