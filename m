From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <000e01c3f72a$747ad540$370a0a0a@LABCOMPUTO5>
Subject: Re: digital video
Message-ID: <24589.1077261304@www32.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 19 23:22:00 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Gildardo Antonio <adavila@citedi.mx>
Cc: linux1394-devel@lists.sourceforge.net

> I have a canon GL1 camera, i've all ready established communication  
> (using dvgrab) via ieee1394, the comunication is stil slow compared to  
> the so called 480Mbps it's normal to the naked eye, but i need it for
image  
> processing.  ¿where can I find the structure of bits that are transmitted
over  
> the 1394 port? (header, audio, video, etc) 
>  
> ¿does any body have source code, to just get the RGB of a video over  
> firewire? 
 
Hi Gildardo, 
 
what exactly is slow ? 
Your camera transmits the video in the dv format at a fixed speed. You can
find 
information about the dv format in the internet :-) 
The decoding with libdv is not the fastest (at least the mplayer guys said
that 
libdv is quite slow). This can probably be optimized. 
You can get all the code you want from the internet, it's free. 
Btw. firewire is 400 Mbps  
 
Bye 
Alex 
 

-- 
GMX ProMail (250 MB Mailbox, 50 FreeSMS, Virenschutz, 2,99 EUR/Monat...)
jetzt 3 Monate GRATIS + 3x DER SPIEGEL +++ http://www.gmx.net/derspiegel +++




