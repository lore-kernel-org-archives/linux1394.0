Message-ID: <41D31378.2090408@adelphia.net>
From: "Caleb J. Howard" <calebh@adelphia.net>
MIME-Version: 1.0
Subject: Re: Coriander setup problems
References: <41D30F5A.2090002@adelphia.net>
In-Reply-To: <41D30F5A.2090002@adelphia.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 29 12:29:00 2004
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Caleb J. Howard" <calebh@adelphia.net>, coriander-devel@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net, damien@douxchamps.net

Perhaps I am a bonehead.

I mean to develop using IIDC, but was testing my initial hardware 
configuration using my camcorder.  Now I see that Kino is more aimed at 
camcorders, and that Coriander is not.  I will buy a IIDC camera today, 
and continue.

...nevermind.

Thanks!

Caleb J. Howard wrote:

> Hello Clever and Experienced People,
>
> I  have recompiled the libdc1394 libraries, and linked them from where 
> they compiled (/usr/local/lib/) to /usr/lib.  This made Coriander find 
> them at launch time.  Then I  set the read/write permissions on 
> /dev/raw1394, and /dev/video1394, which solved another problem which  
> Coriander reported.  All this is on Coriander 1.0.0.
>
> Now, I get the following error:
>
> --------------------------------------------------------
> Warning: could not find a Digital Camera on the bus.
>
> Please check that:
> - the cables are properly set
> - the devices on the bus are properly powered
> - your camera is compliant with the Digital Camera specs (see 
> http://www.1394ta.org).
>
> NOTICE:
> All consumer grade cameras in which you can insert a video tape are 
> NOT compliant with the above-mentioned specifications and therefor 
> cannot be controlled with Coriander.  These cameras can   be 
> controlled with the AV/C  protocol, please refer to 
> http://www.linux1394.org
> --------------------------------------------------------
>
> Now, gscanbus works fine, so I think the cables and the power are OK.  
> I also think my Sony DCR-TRV10 NTSC (HandyCam) is 1394 compliant.  I 
> could find no mention of  this model on 1394ta.org.  Perhaps it's 
> non-compliant, but  it works well with gscanbus, and my Mac.
>
> I'll  keep poking, but I sincerely appreciate any help which  any of 
> you may  provide.
>
> Thanks!
>


-- 
-caleb

=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
 Caleb J. Howard - calebh@adelphia.net (home) - caleb@rhythm.com (work)
      http://howards.vigilante.net/Caleb/Personal/CalebMain.html
      'It was for this you were called, created, formed and made.'
-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=




