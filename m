From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
Subject: iso problems with Transmeta Crusoe/Longrun
Message-ID: <15648.1068560542@www59.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 11 06:23:04 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi, 
 
with a 800 MHz Transmeta Crusoe with Longrun chipset I experience heavy
problems when receiving iso 
packets. 
If I simply start the iso transmission from the camera to the box, it works.
 
If I do anything, e.g. start some small app while the iso receiving is
active, I don't receive all packets. 
I'm already using mlock() for all my buffers and pthread_setsched() to set
real-time priority. 
I expect to receive 1090 packets, each containing 2940 bytes. 
 
I think it might be related to the dma/pci bus handling of the chipset... 
 
Btw. the same effect happens under windows with a the same camera hardware
but completely independent 
written driver software. 
 
Any ideas ? 
 
Bye 
Alex 
 

-- 
NEU FÜR ALLE - GMX MediaCenter - für Fotos, Musik, Dateien...
Fotoalbum, File Sharing, MMS, Multimedia-Gruß, GMX FotoService

Jetzt kostenlos anmelden unter http://www.gmx.net

+++ GMX - die erste Adresse für Mail, Message, More! +++




