From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <20031203012131.GA6988@indigita.com>
Subject: Re: ISO rx modes patch breaks backwards compatibility
Message-ID: <32003.1070435640@www58.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec  2 23:15:01 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jim Radford <radford@indigita.com>
Cc: linux1394-devel@lists.sourceforge.net

> Hi Alexander, 
>  
> The following patch breaks binary compatibility for my isoch apps that 
> use PACKET_PER_BUFFER_MODE.  It changed the size of the structure 
used 
> in the ioctl and more importantly changed the way one indicates 
> PACKET_PER_BUFFER_MODE.  Was this intentional?  If so, any 
suggestions 
> on how to write an app that will work with kernels both before and 
> after this patch goes in? 
>  
> Thanks, 
> -Jim 
 
I'm afraid there's no way around it. 
The packet_per_buffer/bufferfill mode selection didn't work correctly before
my 
patches. Since it was obvious that the changes are source incompatible and 
nobody objected, I think this means that basically everybody agreed with the

changes. 
The only version of libraw1394 which contains the new iso api is 0.10, so
it's 
not nice but I think (if you want to support both versions) write one
version for 
0.10 and one for all later versions, i.e. ifdef the iso_recv_init function
call. 
 
Bye 
Alex 
 

-- 
+++ GMX - die erste Adresse für Mail, Message, More +++
Neu: Preissenkung für MMS und FreeMMS! http://www.gmx.net





