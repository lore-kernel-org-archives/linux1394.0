From: Michel Scherhage <techlab@dhd4all.com>
Message-ID: <200418174332.551360@pcms>
In-Reply-To: <20041613827.970733@pcms>
Subject: Firewire webcam to v4l output
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  8 08:45:03 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Dear Development team,

I'm looking for any that can help me create a video4linux module
for the firewire webcams.

I know there is a way to use the vloopback device to create v4l
output. However this is to indirect and I am unable to get this
to work. There are also lots of XWindows applications out their.
However I am using a RedHat based distribution that doesn't have
any graphical system. I want to be able to use the Apache
webserver to show the steams with an Java applet.

I've currently got a similar system up and running, with a simple
usb webcam on a RedHat 9 based system. Yet I want to be able
to use the faster I-Bot Firewire webcam.

I'm thinking about using the libdc1394 API to create a direct link
to the Video4linux or maybe even the Video4linux2 output.

If anyone can help me out here I would appreciate it.

Cheers,
Michel Scherhage




