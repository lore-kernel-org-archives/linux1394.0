From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <200403231600.38901.alois.flamme@gmx.de>
Subject: Re: errorcode after asynchronous transmission
Message-ID: <2227.1080112391@www65.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 23 23:14:02 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alois Flammensboeck <alois.flamme@gmx.de>
Cc: linux1394-devel@lists.sourceforge.net

> Hi all, 
> I solved the problem of registering only 128 kb arm-addresspace. Now I use

> Kernel 2.6 so everything works fine and nothing has to be pached. But once

> again I've got a Problem. I'll do an asynchronous transmission between two

> linux boxes. After raw1394_start_write I'll check the errorcode to decide 

> whether it was successfully or not. But I always get the same Errorcode by

> the TagHandler namely 0x0001000A. It doesn't make any difference if there 
> is a registered addressspace at the other node or not. Am I doing anything
 
> wrong? 
 
To answer your question: probably ;-) 
 
Can you please provide some more information ? E.g. some lines of code ? 
 
Bye 
Alex 
   

-- 
+++ NEU bei GMX und erstmalig in Deutschland: TÜV-geprüfter Virenschutz +++
100% Virenerkennung nach Wildlist. Infos: http://www.gmx.net/virenschutz




