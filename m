Date: Sat, 8 Jan 2011 18:09:49 +0100
From: =?ISO-8859-15?Q?H=E5kan_Johansson?= <f96hajo@chalmers.se>
Subject: Sending time over serial cable and firewire
Message-ID: <alpine.DEB.1.10.1101081743540.9876@org-pc51.fy.chalmers.se>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="276953968-302052221-1294506592=:9876"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: hackers@lists.ntp.org, chrony-dev@chrony.tuxfamily.org, linux1394-devel@lists.sourceforge.net, gpsd-dev@lists.berlios.de

--276953968-302052221-1294506592=:9876
Content-Type: text/plain; charset="ISO-8859-15"; format=flowed
Content-Transfer-Encoding: 8bit


Two programs, serial_ntpshm and ieee1394_ntpshm, to send and receive time 
stamps over a serial null-modem line or firewire bus are available at

http://fy.chalmers.se/~f96hajo/serial_ntpshm/serial_ntpshm_20110108.tar.gz

The serial transmission is with RTS/CTS and DTR/DTS, with the time of the 
latched signals transmitted in cleartext.  The receiving end does 
time-limited polling.  For firewire the bus cycle timer is used, with the 
transmitter broadcasting local measurements of it.  (See attached README 
for more details.)  Accuracy for both seems to be a few us or better.

For firewire, I suspect that the unsolicited direct broadcasting on a 
fixed isochronous channel is a bit 'impolite', perhaps there is a better 
way?

Sorry for the cross-posting, I imagine the topic (of PPS and such) to be 
of interest to some readers on all.  (Or suggestions on how to abuse a 
firewire bus less.)

Cheers,
Håkan
--276953968-302052221-1294506592=:9876--



