From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <200311181152.22043.alois.flamme@gmx.de>
Subject: Re: How to break a isochronous transmission clean?
Message-ID: <12639.1069225462@www63.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 18 23:05:06 2003
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alois Flammensboeck <alois.flamme@gmx.de>
Cc: linux1394-devel@lists.sourceforge.net

> Hi, 
> After two days of testing how i could break an persistent Connection I 
> decided  
> to ask this mailinglist. With persistent I mean, that one Node is already 

> sending isochronous packets but the other node should abort receiveing  
> datapackets. At the moment I start isochronous operation by calling  
> raw1394_start_iso_rcv. Then I call raw1394_loop_iterate  as long as I want

> to listen to the "datastream". Then I thought I only must call  
> raw1394_stop_iso_rcv to stop receiving. But it seems stop_iso_rcv is 
> calling  
> loop_iterate many times to empty the buffer.? Is there any possibility to 

> stop the operation immediately? 
 
Did you try handling the case simply in your app ?  
I.e. when you call stop, also set a boolean variable to false, which you can

check in your iso recv handler ? 
 
Bye 
Alex 
 

-- 
NEU FÜR ALLE - GMX MediaCenter - für Fotos, Musik, Dateien...
Fotoalbum, File Sharing, MMS, Multimedia-Gruß, GMX FotoService

Jetzt kostenlos anmelden unter http://www.gmx.net

+++ GMX - die erste Adresse für Mail, Message, More! +++




