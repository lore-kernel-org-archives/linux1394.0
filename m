Message-ID: <41D3253D.9000209@adelphia.net>
From: "Caleb J. Howard" <calebh@adelphia.net>
MIME-Version: 1.0
Subject: Re: Coriander setup problems
References: <41D30F5A.2090002@adelphia.net> <41D31378.2090408@adelphia.net>
In-Reply-To: <41D31378.2090408@adelphia.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 29 13:45:09 2004
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Caleb J. Howard" <calebh@adelphia.net>
Cc: coriander-devel@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net, damien@douxchamps.net

I am, in fact, a bonehead.  Thanks, Damien, and all.

As boneheaded as I assuredly am, I must still develop a proof-of-concept 
app in a month.  I am  quite glad for these fora (forums?).   I am 
currently subscribing to the Coriander user and developer  lists.  
Someone mentioned and reviewed a recent 1394 book, which I am  going to 
hit pretty hard.

I have programmed professionally for a games company,  but most of my 
experience is solving visual problems digitally in the film effects 
industry.  Most recently, I  did  flocking  autonomous snakes for 
"Elektra".  For this reason, I am quite without experience  where 1394 
is concerned.

I hope my greeness doesn't come off as severe idiocy.  I shall try to 
think for myself, but I hope to draw as I  always have, upon the 
experiences of clever people around me, where my own thinking may be 
slow, or ignorant.

I   thank you  in advance for the help I hope this forum  will provide.

-caleb

Caleb J. Howard wrote:

> Perhaps I am a bonehead.
>
> I mean to develop using IIDC, but was testing my initial hardware 
> configuration using my camcorder.  Now I see that Kino is more aimed 
> at camcorders, and that Coriander is not.  I will buy a IIDC camera 
> today, and continue.
>
> ...nevermind.
>
> Thanks!
>
> Caleb J. Howard wrote:
>
>> Hello Clever and Experienced People,
>>
>> I  have recompiled the libdc1394 libraries, and linked them from 
>> where they compiled (/usr/local/lib/) to /usr/lib.  This made 
>> Coriander find them at launch time.  Then I  set the read/write 
>> permissions on /dev/raw1394, and /dev/video1394, which solved another 
>> problem which  Coriander reported.  All this is on Coriander 1.0.0.
>>
>> Now, I get the following error:
>>
>> --------------------------------------------------------
>> Warning: could not find a Digital Camera on the bus.
>>
>> Please check that:
>> - the cables are properly set
>> - the devices on the bus are properly powered
>> - your camera is compliant with the Digital Camera specs (see 
>> http://www.1394ta.org).
>>
>> NOTICE:
>> All consumer grade cameras in which you can insert a video tape are 
>> NOT compliant with the above-mentioned specifications and therefor 
>> cannot be controlled with Coriander.  These cameras can   be 
>> controlled with the AV/C  protocol, please refer to 
>> http://www.linux1394.org
>> --------------------------------------------------------
>>
>> Now, gscanbus works fine, so I think the cables and the power are 
>> OK.  I also think my Sony DCR-TRV10 NTSC (HandyCam) is 1394 
>> compliant.  I could find no mention of  this model on 1394ta.org.  
>> Perhaps it's non-compliant, but  it works well with gscanbus, and my 
>> Mac.
>>
>> I'll  keep poking, but I sincerely appreciate any help which  any of 
>> you may  provide.
>>
>> Thanks!
>>
>
>


-- 
-caleb

=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
 Caleb J. Howard - calebh@adelphia.net (home) - caleb@rhythm.com (work)
      http://howards.vigilante.net/Caleb/Personal/CalebMain.html
      'It was for this you were called, created, formed and made.'
-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=




