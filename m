From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <14285.1065084050@www38.gmx.net>
Subject: Re: [PATCH] last missing part of iso_recv_flush() function
Message-ID: <2010.1065506350@www64.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct  6 23:00:06 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> Hi,  
>   
> my raw1394_iso_recv_flush() patch already made it into svn, both 
> libraw1394 
> and ieee1394 modules.  
> The only thing which is missing is the header entry in raw1394.h  
> Patch attached, please apply.  
>   
> Bye  
> Alex  
 
Could somebody please be so kind to apply this one-liner ? 
raw1394_iso_recv_flush() flushes all already received iso packets, which are
still sitting in kernel space, 
because their number is less than the notification interval, into userspace.
That's the only way I found to 
receive all iso packets I'm waiting for. And as I said, the implementation
is already committed, only this one 
header line is missing. 
 
Thanks 
Alex 
 

-- 
NEU FÜR ALLE - GMX MediaCenter - für Fotos, Musik, Dateien...
Fotoalbum, File Sharing, MMS, Multimedia-Gruß, GMX FotoService

Jetzt kostenlos anmelden unter http://www.gmx.net

+++ GMX - die erste Adresse für Mail, Message, More! +++




