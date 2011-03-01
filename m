Message-ID: <4D6CC2D4.5020601@ladisch.de>
Date: Tue, 01 Mar 2011 10:56:36 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH v6] ALSA: add LaCie FireWire Speakers/Griffin FireWave
	Surround driver
References: <4D46933D.5050609@ladisch.de>	<4D4FB7C8.7090501@ladisch.de>	<4D4FB7F6.8000801@ladisch.de>	<4D53B412.9020201@ladisch.de>	<4D5928AA.4060609@ladisch.de>	<4D6609C2.4070604@ladisch.de>	<20110224180418.GE31519@redhat.com>	<4D669F88.5040005@ladisch.de>	<4D67588D.3000200@ladisch.de>
	<20110225212623.681ceb40@stein>
In-Reply-To: <20110225212623.681ceb40@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Stefan Richter wrote:
> Which of the /usr/share/alsa/cards/FWSpeakers.conf variant shall be used?
> The one which you posted first, or the one with teh additional softvol
> sections, or none?

The softvol definitions aren't needed if the device has working volume
controls.  The .conf file is needed to get the dmix plugin for the
"default" device to allow multiple applications to play simultaneously.

I've change the .conf to remove the FireWave's surround40 definition
which wouldn't work.


Regards,
Clemens



