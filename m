Message-ID: <3E2DAA3E.90401@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: setting the port
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 21 12:16:01 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

I'm confused by something. I've written this off as "it works, who 
cares" until now, but now I think to understand it a bit better.

I followed Dan's pattern of assigning a handle to a port:

     do
     {
       if(raw1394_get_port_info(isoEjectionHandle, NULL, 0) < 0)
      {
           perror("raw1394_get_port_info");
           return ERROR;
       }
         raw1394_set_port(isoEjectionHandle, 0);
     } while (errno == ESTALE);
     if(errno)
     {
         perror("raw1394_set_port");
         return ERROR;
     }


If I understand this correctly, it gets the port info and makes sure 
that that is simply possible. It doesn't actually do anything with the 
info. Does it change the state of the passed handle at all? And then it 
tries to set the port (card/controller/whatever). And if an ESTALE 
occurs, it'll try it all again. ESTALE, that would occur if a bus reset 
took place... when? Between the get_port_info and the set_port? If the 
get_port_info fails for any reason, we of course bail. Now I'm presented 
with the need to also make it deal with EINTR. Am I going to have to 
nest the same do{} while pattern around the get_port_info? and cause the 
outer while to trap both ESTALE and EINTR? It seems like there ought to 
be a simpler way to get a handle to a given card.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




