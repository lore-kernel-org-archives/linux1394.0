Message-ID: <4191C50E.7070306@adelphia.net>
From: "Caleb J. Howard" <calebh@adelphia.net>
MIME-Version: 1.0
Subject: Re: multiple cameras on  firewire
References: <41908FB7.50803@adelphia.net> <24314.64.6.108.100.1100021113.squirrel@www.dennedy.org>
In-Reply-To: <24314.64.6.108.100.1100021113.squirrel@www.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov  9 23:38:02 2004
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dan@dennedy.org
Cc: linux1394-devel@lists.sourceforge.net

dan@dennedy.org wrote:

>>I want to set up a linux box with three cameras to capture
>>simultaneously in to  one application.  I have to build a  system from
>>    
>>
>
>What does the app do with the video images: encode, analyse, process, or
>save it to disk? The reason is because the CPU or storage access overhead
>in these tasks can be an issue.
>  
>

Well, I'm going to watch the stream of images from the first camera - 
dumping them until I see an object enter frame.  Then, I'll be capturing 
and processing/analyzing the images from three cameras at different 
positions.  I believe (hope) that I  can work entirely in RAM - 
streaming images (via DMA) into a buffer - doing minimal work until my 
trigger event, and then doing more involved work on only a few frames.

I'm familiar with image processing - and the other Math I need - to a 
large extent,  but admit I am unsure about the capacity of a typical PC 
bus to accomodate multiple streams of uncompressed video.

>>From your experiences,   could you  please give your opinion as to:
>>
>>- A/The reliable linux distro/kernel  to use.
>>    
>>
>
>Trying to start a flamewar? ;-)
>  
>
:-)  I used to be an Amiga guy.  (Does that even mean anything 
anymore?)  Then I ran SGIs for a while.  Now I'm all Linux and 
Mac-like.  I was even a BeOS registered developer.  I'm in it for a good 
scrap - in defence of the (underdog) better system, of  course.  ;-)

>For ieee1394, a late model kernel 2.4 is generally most stable. It seems
>most trouble with kernel 2.6 is more related to sbp2 (storage) than video,
>however. No comment on distro as I dont think it has much relevance here.
>  
>

Thanks!

>>- How does firewire compare to the other video capture interfaces like
>>those used by Coreco?  Are there advantages to the latter?
>>    
>>
>
>I dunno Coreco. The disadvantage might then be lack of existing software
>interfaces from existing open source code.
>  
>

If IEEE1394 will do what I  need, and I think it will, then I think 
that'll be my choice.

>>- In a nutshell, what are the salient differences between  DV and IIDC
>>cameras?
>>    
>>
>
>DV is non-temporal, intra-frame compressed NTSC or PAL (there are new HD
>formats too). Compression is pretty low (~5:1), but also uses 4:1:1 or
>4:2:0 chroma subsampling for analog compression unless you use one of the
>"Pro" variants for which there is little to none open source software
>support AFAIK.IIDC does all sorts of resolutions and framerates depending upon model,
>and it is uncompressed.DV supports audio with very tight sync due to interleaving in the
>bitstream. IIDC does not provide audio.
>  
>

H'excellent.  I think IIDC has the versatility I'm after, and sound is 
not a part of my  current  needs.

>>- Is it easier to grab simultaneously from multiple cameras if I use a
>>card per camera?
>>    
>>
>
>DV is essentially limited to 2 streams per "card" (actually bus) because
>it tends to run at a 100mbps data rate instead of the typical 400.
>However, I learned the Canopus ADVC-500 has a dip switch to maybe switch
>it to 200 or 400 (I have not looked at this from the 1394 bus perspective
>yet, where it really matters.) For IIDC, you are limited to expected
>bandwidth constraints based upon a slightly less than 400mbps data rate.
>You can also step up to 1394b and/or dual link cards.
>  
>

Is 1394b as well supported in the  current Linux libs?

>>- What are the essential libraries to get?
>>    
>>
>
>libdc1394 for IIDC and libiec61883 for DV.
>
>  
>
>>- What are some useful additional libraries to get
>>    
>>
>
>For DV, ffmpeg and libdv provide good DV codecs with ffmpeg being slightly
>better (speed and quality).
>  
>
>>- Where gan I get lots of example code?
>>    
>>
>
>Most libs come with examples to get your feet wet. For more advanced stuff
>you can wade through the source of Coriander for IIDC and dvgrab or Kino
>for DV. For ffmpeg, see its ffmpeg.c and ffplay.c.
>  
>

"Coriander",  eh?  I'm there.  It occurs to me that programming is one 
of the only places one may practice vivisection with a clean 
conscience.  :-)

>>- Where are the best docs/references online, or published for a
>>relative  newbie like myself embarking upon such a task?
>>    
>>
>
>Heh, docs?! The docs consist of the specifications, the header files and
>any comments, the examples source, and the actual implementation source as
>a last resort.
>  
>

I guess I can deal with that.  You left out the most important source of 
vital info, though - the community.

>>Many thanks in eager anticipation!
>>
>>I work in digital film effects.  My project is for a personal tech/art
>>piece,  but mostly for interest.
>>    
>>
>
>Well, be sure to let us know about your project when it is launched. Maybe
>even blog about your progress on it.
>  
>
I  will!

Actually, you may find yoursel[f|ves] irritatedly familiar with my 
progress, by the  amount I  may be depending upon the community for 
advice like yours.

Thanks, Dan!  I really appreciate your advice.  I hope you don't mind  
if, as I get my feet wet, I come  back to you for more.  Checking your 
resume, you seem like the shizzle, so to speak, where 1394 is concerned.

Nice photos!  You have a James Spader thing going on in one of your 
pictures. (The one with the "You look like a movie star" caption).  Have 
you seen his new show with Bill Shatner - Boston Legal?  It's  
interesting  in its presentation of the amorality of the legal  
profession, I think.

Speaking of Bill, and so as not to leave you at a disadvantage, here's a 
link, or two to my photo album...

http://howards.vigilante.net/Caleb/Personal/Images/Snapshots.html
http://howards.vigilante.net/Caleb/Personal/Images/Images.html

Oh, and thanks again!

-caleb

=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
 Caleb J. Howard - calebh@adelphia.net (home) - caleb@rhythm.com (work)
      http://howards.vigilante.net/Caleb/Personal/CalebMain.html
      'It was for this you were called, created, formed and made.'
-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=




