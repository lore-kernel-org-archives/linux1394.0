From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <000801c3ce51$059157f0$1201a8c0@halo>
Subject: Re: ISO questio
Message-ID: <21167.1073287038@www24.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan  4 23:18:02 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kim Cochran <kcochran@lpl.arizona.edu>
Cc: linux1394-devel@lists.sourceforge.net

> Hey All, 
>   
> I'm currently running rev139 and I'm still running into problems 
> receiving a specified amount of data.  I can and have received most of 
> the data, however I cannot get the last bit of it.  It looks as though 
> the raw1394_loop_iterate is calling the handler 2048 - 1920 times with a 
> packet size of 64 unsigned chars.  I'm calling the following to get the 
> stream to open:   
> raw1394_iso_multichannel_recv_init(handle, my_iso_recv_handler, 4500, 
> uc1394_packetsize (64), 1) 
 
Do you really need multichannel ? 
I had similar problems in single channel but with dma bufferfill mode.
Switching 
to packet_per_buffer mode solved the problem for me. packet_per_buffer is
not 
possible with multichannel. 
You would also need the latest version of the firewire drivers, if you're
using 
kernel 2.4.x together with my patch you can find at 
http://www.neundorf.net/?page=linux1394.html . 
 
Bye 
Alex 
 

-- 
+++ GMX - die erste Adresse für Mail, Message, More +++
Neu: Preissenkung für MMS und FreeMMS! http://www.gmx.net





