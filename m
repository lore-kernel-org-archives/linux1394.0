From: a.neundorf-work@gmx.net
MIME-Version: 1.0
Subject: what about mlock()ing ?
Message-ID: <569.1057127881@www34.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul  1 23:39:02 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi, 
 
in my application I experience some dropped packets (iso receiving) from
time 
to time. This is caused by swapping activities. It would probably improve
the 
situation if the used memory areas (hande->iso_status.config.data_buf_size) 
would be mlock()ed. 
Now mlock() requires root privileges. 
If the app wouldn't run as root, the mlock() would simply fail. If the user
decides 
to setuid root the app, it would succeed. 
 
What do you think about this ? 
 
Bye 
Alex 
 
 

-- 
+++ GMX - Mail, Messaging & more  http://www.gmx.net +++
Bitte lächeln! Fotogalerie online mit GMX ohne eigene Homepage!




