From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <12437.1065597332@www67.gmx.net>
Subject: Re: [PATCH] arm_set/get_buf()
Message-ID: <15599.1066123284@www28.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 14 02:22:05 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

> Hi,   
>    
> there was consensus on this list that the raw1394_arm_get_buf() and 
> raw1394_arm_set_buf()  should be  included into libraw1394. Originally the
 
> patches came from Alexander Unrau.  
>  
> raw1394_arm_set_buf() enables you to set the contents of an arm-mapped 
> memory area. This is the only  way to fill this memory with data from  
> userspace. raw1394_arm_get_buf() returns the contents.   
> I use raw1394_arm_set_buf() since several months and for me it works 
> absolutely without any problems.   
>    
> I removed the arm_mmap_buf() and arm_unmmap_buf() calls from the patch, 
> since I personally don't need them and here on the list there were also
some 
> issues raised with these functions.   
 
Ok, so there were no objections... 
So I guess this means it is ok to commit the patch to both (2.4 and 2.6) 
branches... 
 
Bye 
Alex 
 

-- 
NEU FÜR ALLE - GMX MediaCenter - für Fotos, Musik, Dateien...
Fotoalbum, File Sharing, MMS, Multimedia-Gruß, GMX FotoService

Jetzt kostenlos anmelden unter http://www.gmx.net

+++ GMX - die erste Adresse für Mail, Message, More! +++




