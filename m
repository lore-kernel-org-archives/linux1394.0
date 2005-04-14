Message-ID: <425EB097.1060904@ptgrey.com>
From: Don Murray <donm@ptgrey.com>
MIME-Version: 1.0
Subject: Re: Camera Syncronization
References: <OF2FCF7EEE.B372A85F-ONC1256FE3.00223AE1-C1256FE3.00227CD0@gom.com>
In-Reply-To: <OF2FCF7EEE.B372A85F-ONC1256FE3.00223AE1-C1256FE3.00227CD0@gom.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 14 11:06:21 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: T.Evers@gom.com
Cc: Damien Douxchamps <damien@douxchamps.net>, Andrew Hogue <hogue@cs.yorku.ca>, linux 1394 development list <linux1394-devel@lists.sourceforge.net>, linux1394-devel-admin@lists.sourceforge.net

T.Evers@gom.com wrote:

>We alwys use an old fashioned Analogue Oscilloscope,
>set the timebase to whateever accuracy you want to see, then set the
>cameras to a short exposure time and let them capture the oscilloscopes
>display.
>the images taken will reveal any lag (I caught some up to 1 microsecond,
>you need a bright oscilloscope for that)
>  
>

I asked the guys in our support group this question.

What they recommended is  to use a "computer stopwatch" program (maybe 
something like this:
http://www.stopwatch-timer.com/) and take pictures of it on your 
computer screen.

I pointed out to the guy who suggested this that your screen retrace 
will have a granularity of only 1/60 or 1/72 of a second anyway, poorer 
than the 10 ms granularity that the stopwatch program claims it has.  He 
said, "yeah, but you use a CRT screen and you compare the positions of 
the horizontal retrace lines on the screen".  I guess if you could 
identify, say, 10 positions within your CRT screen, then you could get a 
granularity of 1/(60*10)  which would be in the 2ms range.

Its a bit of a hack, not as good as the oscilloscope.  But it made sense 
to me and it would be easy for those without an oscilloscope.  I haven't 
tried this myself though.

Don





