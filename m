From: a.neundorf-work@gmx.net
MIME-Version: 1.0
Subject: rawiso recv problem
Message-ID: <2942.1056461163@www66.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 24 06:27:08 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi, 
 
I try to receive data via an iso channel using the new rawiso api. 
I know that the sender will send exactly 4364 packets, each 2940 bytes big. 
I call  
raw1394_iso_recv_init(handle, newiso_recv_handler, 2000, 2940, iso_channel,
-1); 
then I tell the sender to start sending. 
Now my problem is, that I don't receive all packets. 
I removed the line  
 
static unsigned int _raw1394_iso_dropped(raw1394handle_t handle) 
{ 
        unsigned int retval = handle->iso_packets_dropped; 
//      handle->iso_packets_dropped = 0; 
        return retval; 
} 
 
so that the dropped-counter accumulates. But still the number of received
packets plus the number of 
dropped packets is below the expected number. I played around with the
irq_interval and was able to see 
some changes, but still packets are missing. I have a lot of dropped
packets, the drops happen when I get 
arm events. But I don't do much in reaction to these arm events, basically I
only fprintf(stderr,"arm event\n"); 
and that's all. 
Usually I get numbers like  approx. 3200 packets received + 700 packets
dropped, so there are still 400 
packets missing. Where could they hang around ? 
The box is a P III/450 128 MB. 
 
Thanks for any hints 
Alex 
 

-- 
+++ GMX - Mail, Messaging & more  http://www.gmx.net +++
Bitte lächeln! Fotogalerie online mit GMX ohne eigene Homepage!




