Message-ID: <5b45756a0506091219539cb86b@mail.gmail.com>
From: Hani Mustafa <hani.mustafa@gmail.com>
Reply-To: Hani Mustafa <hani.mustafa@gmail.com>
Subject: SBP-2 target implementation
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun  9 12:22:32 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello folks!

I have implemented an SBP-2 target (minus task management) on linux.
There are however some issues that I'm not sure how to go about:

1) How should the configuration interface look like?=20

Right now, it only supports scsi devices but it should at some point
in time support ATA via libata. There could be a sysctl directory with
all the supported devices (initially zeroed out), and can then be
enabled in run-time.

To avoid complexity, we can make it support only one device a time as
a load module parameter.

2) _If_ we are going to go for run-time configuration then
config_roms.c need to be made more dynamic (since I'm currently using
a static declaration like ip1394).

What do you guys think?

~Hani Mustafa



