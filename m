Subject: Re: question about hpsb_speedto_maxrec[]
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <1054152369.1230.38.camel@stevek>
References: <1054152369.1230.38.camel@stevek>
Message-Id: <1054161538.1229.65.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 28 15:40:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

I just committed a change to alter the values in that table to
correspond to the 1394 spec.  Values for speeds above S400 appeared to
be thinkos.

On Wed, 2003-05-28 at 13:06, Steve Kinneberg wrote:
> I was looking at the values in the array hpsb_speedto_maxrec[] and
> noticed that it starts with a value of 7 which corresponds to a payload
> size of 256 bytes.  Is there a reason that it starts with 7 rather than
> 8 or is this a bug that has been overlooked?
> 
> -- 
> Steve Kinneberg
> ACM Systems
> 3034 Gold Canal Drive
> Rancho Cordova, CA  95670
> Phone: (916) 463-7987
> Email: kinnebergsteve at acmsystems dot com
> 
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: eBay
> Get office equipment for less on eBay!
> http://adfarm.mediaplex.com/ad/ck/711-11697-6916-5
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




