Subject: Re: Hanging on dc1394_dma_multi_capture
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <Pine.LNX.4.56.0308141502540.2333@nemesis.cs.yorku.ca>
References: <Pine.LNX.4.56.0308141502540.2333@nemesis.cs.yorku.ca>
Message-Id: <1060891904.23297.192.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug 14 13:27:01 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Hogue <hogue@cs.yorku.ca>
Cc: linux1394-devel@lists.sourceforge.net

No, not here, but I am only using one camera at a time unless
specifically testing multicam support. Have you seen this with a single
cam as well?

On Thu, 2003-08-14 at 15:08, Andrew Hogue wrote:
> Hi all,
> 
> Has anyone experienced hanging after some time when calling
> dc1394_dma_multi_capture repeatedly?
> 
> I am using kernel version 2.4.21 and the latest libdc1394 .  I have 3
> IIDC cameras connected to the bus and am displaying the images using
> openGL.
> 
> The problem I'm having right now is that after some time which is
> unpredictable it seems to hang indefinitely when trying to capture
> images from the cameras.  Typically it happens between 5000 and 20000
> captured frames but seems totally random.
> 
> Any ideas?
> 
> -- Andrew
> 
> 
> 
> 
> -------------------------------------------------------
> This SF.Net email sponsored by: Free pre-built ASP.NET sites including
> Data Reports, E-commerce, Portals, and Forums are available now.
> Download today and enter to win an XBOX or Visual Studio .NET.
> http://aspnet.click-url.com/go/psa00100003ave/direct;at.aspnet_072303_01/01
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




