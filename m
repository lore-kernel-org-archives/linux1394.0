Date: Tue, 16 Aug 2016 17:11:00 +0200
From: Philippe De Muyter <phdm@macqel.be>
Subject: pointgrey Chameleon3 3.2 MP Color USB3 and coriander
Message-ID: <20160816151100.GA19014@frolo.macqel>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: libdc1394-devel@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

Hi libdc1394/coriander experts,

I have used previously coriander successfully with firewire pointgrey cameras,
but now I try to work with a pointgrey USB3 Chameleon3 3.2 MP camera,
without success.  I thought, reading this list regularly, that this
should work without any problem.

I see the camera listed by libusb :

	Bus 004 Device 006: ID 1e10:3300 Point Grey Research, Inc.

and I have, I hope, the latest versions of the relevant softwares :

Name        : coriander
Version     : 2.0.2
Release     : 3.9


Name        : libdc1394-22
Version     : 2.2.4
Release     : 47.2


Name        : libusb-0_1-4
Version     : 0.1.13
Release     : 31.1


Name        : libusb-1_0-0
Version     : 1.0.20
Release     : 1.1

This is on a opensuse leap 42 system.

When I start coriander, it opens a pop-up saying it did not find
any camera.

Any hint on what to do to make coriander at least list the camera,
and be able to display the images sent by the camera ?

TIA

Philippe

-- 
Philippe De Muyter +32 2 6101532 Macq SA rue de l'Aeronef 2 B-1140 Bruxelles



