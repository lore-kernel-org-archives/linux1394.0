From: "kedar n" <kedarnag@hotmail.com>
Subject: Re: FireWire Help
Mime-Version: 1.0
Message-ID: <F54SpB28sS0Um3rGlZs0005708a@hotmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 28 02:43:04 2003
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: tgriggs@keyww.com

Dear Travis Griggs ,

I want to develop a data transfer application using firewire ports.
I will have a sender application on one machine which will send the 
datastream. On the other machine the data stream will be captured by a 
listner application.

I am using a 6-pin firewire cable to connect the firewire ports.


Regards,
Kedar







>From: Travis Griggs <tgriggs@keyww.com>
>To: linux1394-devel@lists.sourceforge.net
>Subject: Re: FireWire Help
>Date: Wed, 26 Mar 2003 09:34:07 -0800
>
>kedar wrote:
>>Hai All,
>>
>>Could you please suggest me an apllication which can
>>tranmsit data between two systems with firewire
>>interfaces that are connected by a firewire cable.
>
>Kedar, could you give a little more information on what you want to 
>accomplish? Do you want to use isoc or async? There are a couple of 
>different protocol libraries/apps, and sometimes it seems that people are 
>able to paste their application's needs on top of one these. For my own 
>part, I know that what you ask is very doable. I'm running data processing 
>involving 6 separate computers. Four producing seperate data streams, fed 
>into one node which does intermediate processing, feeding the unified data 
>stream to the 6th cpu. All via firewire.
>
>Much of that due to all the great help provided by members of this list 
>(thanks again all).
>
>--
>Travis Griggs
>Key Technology
>One Man's Pink Plane is Another Man's Blue Plane
>
>
>
>-------------------------------------------------------
>This SF.net email is sponsored by:
>The Definitive IT and Networking Event. Be There!
>NetWorld+Interop Las Vegas 2003 -- Register today!
>http://ads.sourceforge.net/cgi-bin/redirect.pl?keyn0001en
>_______________________________________________
>mailing list linux1394-devel@lists.sourceforge.net
>https://lists.sourceforge.net/lists/listinfo/linux1394-devel


_________________________________________________________________
Find a partner. For life. http://www.shaadi.com/ptnr.php?ptnr=hmlql 
Meet@Shaadi.com




