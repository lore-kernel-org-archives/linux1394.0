Message-ID: <AF65BF91C823D511848D00B0D0AAE290A8DBD1@exchange.drives.eurotherm.co.uk>
From: "Wurmsdobler, Peter" <Peter.Wurmsdobler@eurothermdrives.com>
Subject: IP over 1394 XP compatibility
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec 12 01:59:05 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

Hello,

I am currently struggling to implement IP over 1394 in an embedded system.
Following the RFC 2734 in my implementation, I expected that an XP station
will be able to communicate with my embedded system. However, XP does not
recognise my system as IP over 1394 enabled. Watching the 1394 traffic by
FireSpy, I could not see any GASP messages being sent from the XP station,
but rather Read and Write requests to set up IP over 1394. If I understand
the RFC correctly, GASP messages should do the job. Or did I miss something?

Thanks for any advice and hints,

Peter Wurmsdober
Eurotherm Drives Ltd.
Littlehampton, BN17 7RZ, UK
TEL: +44 19 03 73 73 58
FAX: +44 19 03 73 71 07



