Subject: Re: Broadcast commands
MIME-Version: 1.0
Message-ID: <OFF91DC47E.1BDB386C-ONC1256E7B.0033C76C-C1256E7B.003440E2@gom.com>
From: T.Evers@gom.com
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 19 02:31:02 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

1394a Specs say that the Node-Id 63 is to be used for Broadcast=20
Communication.
All nodes shall receive commandos sent to this node-id and do not snet=20
return codes or acks.
Indeeed this works for most of the Firewire Cameras.
I use it to capture snychronized. (write Single-shot register 61C on=20
broadcast node and every cam on the bus receives the command in the same=20
125us bus intervall.
this is very accurate (< 100us jitter seen on oszilloskope)

--=20
Mit freundlichen Gr=FC=DFen,
Dipl.-Ing. Tim Evers
GOM mbH
Braunschweig, Deutschland=20
(www.gom.com)




Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
Sent by: linux1394-devel-admin@lists.sourceforge.net
19/04/2004 10:53

=20
        To:     linux 1394 development list <linux1394-devel@lists.sourcefo=
rge.net>
        cc:=20
        Subject:        Broadcast commands


Hi all,

I'm wondering if it's possible to send a broadcast command on the 1394
bus. Specifically, I would like to send an 'ISO START' command to
several cameras at the same time (1/10000s tolerance).

Is this kind of thing implemented, let alone in the 1394 specs?

Thanks in advance,=20

Damien

--=20
  _    Damien Douxchamps
 ('-   PhD Student / Research Assistant
 //\   Image Processing Group, Communications Lab, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html



-------------------------------------------------------
This SF.Net email is sponsored by: IBM Linux Tutorials
Free Linux tutorial presented by Daniel Robbins, President and CEO of
GenToo technologies. Learn everything from fundamentals to system
administration.http://ads.osdn.com/?ad_id=3D1470&alloc_id=3D3638&op=3Dclick
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel






