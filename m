Date: Tue, 24 May 2011 20:28:04 +0200
From: =?ISO-8859-1?Q?Bj=F8rn_Forbord?= <bforbord@broadpark.no>
Subject: Pinnacle FireWire
Message-id: <4DDBF8B4.8010807@broadpark.no>
MIME-version: 1.0
Content-type: multipart/alternative;
	boundary="Boundary_(ID_d0FWn8EUjuQv6OtYH6e+mw)"
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net

This is a multi-part message in MIME format.

--Boundary_(ID_d0FWn8EUjuQv6OtYH6e+mw)
Content-type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable

Does not work in ubuntustudio 11.04.

    Code:

    bf@ubustudio:~$ lspci -nn |grep IEEE
    05:00.1 FireWire (IEEE 1394) [0c00]: Pinnacle Systems Inc. Device
    [11bd:0015]

    dmesg
    .....
    [ 1207.065657] firewire_ohci: Register access failure - please
    notify linux1394-devel@lists.sf.net
    [ 1207.065673] firewire_ohci: Register access failure - please
    notify linux1394-devel@lists.sf.net
    [ 1207.065690] firewire_ohci: Register access failure - please
    notify linux1394-devel@lists.sf.net
    [ 1207.065708] firewire_ohci: Register access failure - please
    notify linux1394-devel@lists.sf.net
    [ 1207.065725] firewire_ohci: Register access failure - please
    notify linux1394-devel@lists.sf.net
    [ 1207.065742] firewire_ohci: Register access failure - please
    notify linux1394-devel@lists.sf.net
    .....

When I power off, this seems to be a loop, and I have to do a hard power=20
off.

Is there any way to deactivate firewire in ubuntu 11.04?

Best regards

Bj=F8rn Forbord


--Boundary_(ID_d0FWn8EUjuQv6OtYH6e+mw)
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
  <head>

    <meta http-equiv=3D"content-type" content=3D"text/html; charset=3DISO-8=
859-1">
  </head>
  <body text=3D"#000000" bgcolor=3D"#ffffff">
    Does not work in ubuntustudio 11.04.<br>
    <br>
    <blockquote>Code:<br>
      <br>
      bf@ubustudio:~$ lspci -nn |grep IEEE<br>
      05:00.1 FireWire (IEEE 1394) [0c00]: Pinnacle Systems Inc. Device
      [11bd:0015]<br>
      <br>
      dmesg<br>
      .....<br>
      [ 1207.065657] firewire_ohci: Register access failure - please
      notify <a class=3D"moz-txt-link-abbreviated" href=3D"mailto:linux1394=
-devel@lists.sf.net">linux1394-devel@lists.sf.net</a><br>
      [ 1207.065673] firewire_ohci: Register access failure - please
      notify <a class=3D"moz-txt-link-abbreviated" href=3D"mailto:linux1394=
-devel@lists.sf.net">linux1394-devel@lists.sf.net</a><br>
      [ 1207.065690] firewire_ohci: Register access failure - please
      notify <a class=3D"moz-txt-link-abbreviated" href=3D"mailto:linux1394=
-devel@lists.sf.net">linux1394-devel@lists.sf.net</a><br>
      [ 1207.065708] firewire_ohci: Register access failure - please
      notify <a class=3D"moz-txt-link-abbreviated" href=3D"mailto:linux1394=
-devel@lists.sf.net">linux1394-devel@lists.sf.net</a><br>
      [ 1207.065725] firewire_ohci: Register access failure - please
      notify <a class=3D"moz-txt-link-abbreviated" href=3D"mailto:linux1394=
-devel@lists.sf.net">linux1394-devel@lists.sf.net</a><br>
      [ 1207.065742] firewire_ohci: Register access failure - please
      notify <a class=3D"moz-txt-link-abbreviated" href=3D"mailto:linux1394=
-devel@lists.sf.net">linux1394-devel@lists.sf.net</a><br>
      .....<br>
      <br>
    </blockquote>
    When I power off, this seems to be a loop, and I have to do a hard
    power off.<br>
    <br>
    Is there any way to deactivate firewire in ubuntu 11.04?<br>
    <br>
    Best regards<br>
    <br>
    Bj&oslash;rn Forbord<br>
  </body>
</html>


--Boundary_(ID_d0FWn8EUjuQv6OtYH6e+mw)--

