From: a.neundorf-work@gmx.net
MIME-Version: 1.0
Subject: multiple threads, multiple iso streams, multiple handles...
Message-ID: <18006.1055771912@www63.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 16 06:59:32 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi, 
 
I have some problems finding a good solution to the issues mentioned in the 
subject. 
 
1. I want to receive multiple (maybe 3 or 4) iso streams. I'd like to use
the new 
raw iso api. Should I create a new handle for each stream and then receive
via 
this handle ? Will this work ?  
Or do I have to use the raw1394_iso_multichannel_recv_init() function ? 
 
2. I have to call raw1394 functions from different threads. Currently I have
one 
handle and use pthread mutexes to ensure that I always call only one raw1394

function at a time. Would it be a better (?) way to create a new handle for
each 
new thread and when calling a function, check in which thread I am running 
and use the associated handle ? 
 
3. I had a look at the code of raw1394_new_handle(). This function opens a 
device and does some (minor) communication via this fd. So I guess 
raw1394_handle_new() might consume some time, so that I shouldn't call it to

often in time critical sections. Are these assumptions correct ? 
 
Thanks for any hints 
Alex 
 

-- 
+++ GMX - Mail, Messaging & more  http://www.gmx.net +++
Bitte lächeln! Fotogalerie online mit GMX ohne eigene Homepage!




