Subject: Re: how to receive a fixed amount of isochronous data?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3FE213FB.40906@key.net>
References: <3FE213FB.40906@key.net>
Message-Id: <1071860304.9735.510.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 19 11:16:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-12-18 at 15:54, Travis Griggs wrote:
> I think I've seen this discussed tangentially in the list... I want to 
> recieve a fixed number of data packets (isochronous). Turns out 2048 of 
> 'em, of size 2048. I've got the ring buffer set up at a 1000 and the 
> latency at 100. It seems to pick up a little data from the last fixed 
> chunk transmission, like it never got finished sucking that stuff off. 
> Should I be telling my hardware guys to put a sync bit on the first 
> packet? But then how do I make sure I drain it all the way?

First of all, I assume you are using the new raw1394_iso_ api, correct?

What you describe is basically the way Digital Camera reception works,
and it uses the sync bit. Also, I know video1394 handles this correctly.
I have been meaning to try using the new raw1394 api for Digital Camera
reception, but have not got around to it. So, I can not completely
answer this at the moment. While I have not done a full analysis on
this, maybe try setting the ring buffer to an even factor of 2048, like
512.





