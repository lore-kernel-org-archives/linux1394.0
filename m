Message-ID: <416595E8.3080404@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: does anyone have 1394 working on 2.6.9-rcX? Works in 2.6.8!
References: <BAY9-F31h2wLCVYl4ma00003400@hotmail.com> <4165892F.9040105@controlnet.com>
In-Reply-To: <4165892F.9040105@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct  7 12:17:32 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Mark Knecht wrote:
>     So far so good. I had to emerge gscanbus I hadn't used it in so 
> long. I see my OHCI controller hooked ot my drive and then my drive 
> hooked to the camera. This is a Canon ZR10.
> 
>     What now? I've never messed with recording video under Linux.

Not necessary. Gscanbus shows icons of the devices, which was not
possible on the system of the original poster, where gscanbus was unable
to get any information from the bus because the drivers permanently
remained in an (alleged?) bus reset state.
-- 
Stefan Richter
-=====-=-=-- =-=- --===
http://arcgraph.de/sr/



