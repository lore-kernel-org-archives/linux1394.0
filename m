From: "sean darcy" <seandarcy@hotmail.com>
Subject: Re: does anyone have 1394 working on 2.6.9-rcX? Works in 2.6.8!
Mime-Version: 1.0
Message-ID: <BAY9-F31h2wLCVYl4ma00003400@hotmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct  7 08:57:09 2004
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: mknecht@controlnet.com
Cc: linux1394-devel@lists.sourceforge.net

From: Mark Knecht
>
>    I have a 1394 conferencing camera and a 1394 camcorder here but have 
>never used them under >Linux. If that is important for your original post 
>then I'd be happy and interested in trying them out if >you can give me 
>some input on what applications to try.
>

Great.  First just run gscanbus.  It should show a penguin in a window 
representing your ieee1394 port. Click on the penguin. You should see a 
bunch of info on your port.

Then plug in your camcorder. Another icon should appear in your gscanbus 
window, which represents your camera.

That's it.

All this works correctly for me under 2.6.8.1. Nothing under 2.6.9-rcx.

thanks

sean





