content-class: urn:content-classes:message
MIME-Version: 1.0
Message-ID: <5586DDC4D6DEF04CA34515FCDA8B718CCD14@ntexchange.fillfactory.com>
From: "Pieter Willems" <Pieter.Willems@FillFactory.com>
Subject: (no subject)
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 30 00:07:15 2003
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hello,

I'm currently working on a still camera that uses an embedded linux=20
for its ieee1394 communication. I would like to send the images the
camera takes=20
(the camera first puts them in its memory) from the memory to an other=20
pc (on wich for example windows is running. For this I would like to=20
use the sbp2 protocol (so the pc will actually ask for the images). I=20
am a compleet newbie on sbp2 on ieee1394 so could you please help me=20
with some sample programs/code.

I could realy use this kind of information because so far I learned that
unfortunately SBP2 has the concept of initiator and target, and the
linux (and Windows) drivers support the initiator function. I will need
to develop the SBP2 target function for my application, and I do not
have any sample code for this.

Is there anybody who has been working on this or who can tell me how to
start with this? (Yes, I started reading the SBP2 spec already ;-))

Greetings,

Pieter




