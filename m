Message-ID: <3EEB1416.5060403@cs.unc.edu>
From: Justin Hensley <hensley@cs.unc.edu>
MIME-Version: 1.0
Subject: Re: help
References: <74FB658B2AC5D511B0AB0002A589672F1289C427@cp-its-exs01.mail.saic.com>
In-Reply-To: <74FB658B2AC5D511B0AB0002A589672F1289C427@cp-its-exs01.mail.saic.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 14 05:26:03 2003
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Gothard, Benny M." <BENNY.M.GOTHARD@saic.com>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

I think that's what trigger mode 3  is for.  We're using the pointgrey 
dragonfly in trigger mode 3 to capture synchronized frames.  When then 
do stereo depth extraction on those frames.

http://ptgrey.com/products/dragonfly/index.html

-j

Gothard, Benny M. wrote:

>Multiple simultaneous camera captures.
>
>
>To my knowledge the only way to grab simultaneous images from multiple 
>cameras is if these cameras have internal frame grabbers and synchronous 
>trigger inputs. Otherwise one would need to both sync the triggers, and 
>time sync the data outputs, or have separate 1394 phy busses for each 
>sync triggered camera. Like wise how can one use 1394 to give 
>simultaneous triggers to multiple cameras. Your thoughts?
>
>thanks  benny m gothard
>
>+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
>PLAN: !! good relationships--JESUS & LORD, Family, others, & "then the job"
>+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
>Benny M Gothard     720 981 2418 fax7488    (secretary 2407  fax9270 )
>Senior Ground Vehicle Vetronics Engr.         benny.m.gothard@saic.com
>(default reply)
>SAIC- FCS- MGV-CoreVetronics		      (bgothard@cis.saic.com)
>(alternate)
>8100 Shaffer Parkway #100
>Littleton Co 80127				mobile cell 303 503 6959
>+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
>http://www.saic.com/
>
>
>
>-------------------------------------------------------
>This SF.NET email is sponsored by: eBay
>Great deals on office technology -- on eBay now! Click here:
>http://adfarm.mediaplex.com/ad/ck/711-11697-6916-5
>_______________________________________________
>mailing list linux1394-devel@lists.sourceforge.net
>https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>  
>




